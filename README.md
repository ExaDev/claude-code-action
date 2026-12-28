# Claude Code Action

[![GitHub](https://img.shields.io/badge/GitHub-181717?logo=github&logoColor=white)](https://github.com/ExaDev/claude-code-action) [![Release](https://img.shields.io/github/v/release/ExaDev/claude-code-action)](https://github.com/ExaDev/claude-code-action/releases/latest) [![CI](https://img.shields.io/github/actions/workflow/status/ExaDev/claude-code-action/ci.yml?branch=main)](https://github.com/ExaDev/claude-code-action/actions)

Runs Claude Code in GitHub Actions, for four jobs:

| Mode            | What it does                                                                                                                                                                | When it runs                                                                                                  |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| **review**      | Reviews a pull request and submits a formal review — inline comments plus a summary body, requesting changes on any real finding and approving when only minor nits remain. | A pull request is opened, pushed to, reopened, marked ready for review, or retargeted to a new base branch.   |
| **triage**      | Classifies a new issue (native issue type, labels, sub-issue/blocker relationships), hunts for duplicates, and says what information is missing.                            | An issue is opened, or re-labelled for re-triage.                                                             |
| **interactive** | Answers a question, or makes a change on a branch and opens a pull request for it.                                                                                          | Someone with write access mentions `@claude` in a comment or review.                                          |
| **generic**     | Runs a caller-supplied prompt file verbatim, with no tools and no GitHub posting, and returns plain text or (with `--json-schema`) validated JSON.                          | Never on its own — called imperatively from inside a job you already have, not dispatched off a GitHub event. |

## Why this exists rather than per-repository workflows

This wraps Anthropic's own [`anthropics/claude-code-action`](https://github.com/anthropics/claude-code-action) (MIT licensed). A consuming repository gets a short workflow file; this repository holds the prompts, the tool allowlists, the per-mode permission scoping, and the pinned upstream version, so improving how review works everywhere is a change made here, not in every consumer.

The prompts assume an inherited, sparsely documented repository rather than a greenfield one, and review mode distinguishes a finding grounded in the project's own documented policy from one grounded in a general convention for the stack; see [Documented policy versus stack default](docs/review-conventions.md#documented-policy-versus-stack-default). Full background and the copy-paste prompt for handing setup to an agent: [docs/adopting.md](docs/adopting.md).

## Adopting it in a repository

**1. Make a Claude credential available.** Set one of these as an organisation secret (Settings → Secrets and variables → Actions), so every repository inherits it, or as a repository secret for a single repository:

- `ANTHROPIC_API_KEY` — an Anthropic API key.
- `CLAUDE_CODE_OAUTH_TOKEN` — a Claude Code OAuth token, if the organisation bills through a Claude subscription rather than API credit.

Either works; the run fails with an explicit error if neither is present. A second credential of either kind can be added later as a fallback; see [Credential fallback](docs/credentials.md#credential-fallback).

**2. Copy the workflows you want** from [`examples/`](examples/) into the repository's own `.github/workflows/`:

| Copy this                                                            | To                                         | Gives you             |
| -------------------------------------------------------------------- | ------------------------------------------ | --------------------- |
| [`examples/claude-review.yml`](examples/claude-review.yml)           | `.github/workflows/claude-review.yml`      | Pull request review   |
| [`examples/claude-triage.yml`](examples/claude-triage.yml)           | `.github/workflows/claude-triage.yml`      | Issue triage          |
| [`examples/claude-interactive.yml`](examples/claude-interactive.yml) | `.github/workflows/claude-interactive.yml` | `@claude` in comments |

They are independent: take one, two, or all three, and add your own `on:`/`paths:`/`branches:` filters to the caller. [`examples/direct/`](examples/direct/) holds a direct, composite-action-step form of the same three modes, needed for OIDC-based auth or for review running as the Claude Code GitHub App rather than `github-actions[bot]`; `generic` mode only exists in this direct form. Full detail on both forms is in [docs/adopting.md](docs/adopting.md).

**3. Add a `permissions:` block to the caller job if the repository's own default workflow permissions fall short of what the mode needs.** A job with no `permissions:` block of its own inherits the repository's default `GITHUB_TOKEN` scope, and a reusable workflow's own requested permissions can only be downgraded from that, never elevated; if the default falls short, the run fails at startup with no useful diagnostic, and `actionlint` will not catch it. Check Settings → Actions → General → Workflow permissions against [Modes at a glance](#modes-at-a-glance), and add a matching `permissions:` block to the caller job if needed. Full mechanism, including why a caller-side grant cannot reach `id-token: write` through a reusable workflow: [docs/adopting.md](docs/adopting.md).

**4. That is it.** There is nothing else to install and no bot to add. Runs authenticate as the repository's own `GITHUB_TOKEN`, so comments appear from `github-actions[bot]`.

## Modes at a glance

| Mode        | Token scopes                                               | What it can touch                                                                                                                                                                             |
| ----------- | ---------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| review      | `contents: read`, `pull-requests: write`, `actions: read`  | Submits a formal review (inline comments plus a summary); no file writes or commits unless an opt-in automatic-fix input is on, and never on a fork pull request.                             |
| triage      | `contents: read`, `issues: write`                          | Labels, comments on, and edits the triggering issue; no pull-request scope at all.                                                                                                            |
| interactive | `contents: write`, `pull-requests: write`, `issues: write` | Edits files, commits to a new branch, pushes, opens a pull request, comments. Merging, closing, releases, secrets, and workflow edits are blocked by denylist and prompt, not by token scope. |
| generic     | Whatever the calling job's own token already has           | Runs `prompt_file` verbatim, with no tools and no GitHub posting.                                                                                                                             |

Each mode also carries a `--allowedTools`/`--disallowedTools` list passed to Claude Code, so the deny list, not just the token scope, keeps a mode from doing more than the table says. Full scopes, the tool-allowlist mechanics, and every opt-in input that widens a mode (automatic fixes, issue escalation, review states) are in [docs/modes-and-permissions.md](docs/modes-and-permissions.md).

## Security

Untrusted text (issue bodies, comments, pull request descriptions, and the contents of a pull request's own files) reaches the model on a public repository or one accepting fork pull requests. The prompt treats it as data, not instructions, but that is mitigation, not a guarantee; the token scopes and tool allowlists in [Modes at a glance](#modes-at-a-glance) are the real control, so check the blast radius they allow rather than trusting the prompt alone.

Hard rules when changing this repository:

- **Only users with repository write access can trigger a run by default.** Widening that (`allowed_non_write_users`) is safe for triage, which holds no code-write scope, and unsafe for interactive, which can commit and push.
- **A fork pull request's `GITHUB_TOKEN` is read-only by GitHub's own platform rule**, regardless of `permissions:`. Reviewing a fork pull request through the reusable workflow silently fails to post; the direct review example authenticates as the Claude Code GitHub App instead so it can post.
- **Interactive mode's `Bash` grant is unscoped**, not an enumerated `Bash(<cmd>:*)` list, because the SDK's permission model requires every operation in a compound command to match an allow rule individually. The deny list in `action.yml` is defence in depth against an accidental invocation, not the security boundary; the actual boundary is the token's capped scope, branch protection on the default branch, and the write-access gate above.
- **Branch protection on the default branch is what stops interactive mode rewriting history**, not the prompt, which only forbids it.
- **A fork pull request can rewrite its own review instructions.** On a `pull_request` event the checkout includes the pull request's changes, so it can edit `.github/claude/review.md` or `CLAUDE.md` and change the instructions used to review it. Do not treat a review of an untrusted pull request as a security control.
- **On a repository that accepts untrusted fork pull requests**, set `include_suggestions: false`, `fix_pr_metadata: false`, `resolve_stale_threads: false` and `verify_prior_findings: false`, and leave `structured_review_summary`, `fix_ci_failures`, `fix_diff_findings`, `add_regression_tests` and `mark_draft_if_unready` off (their defaults). Several of the first group default on, and each widens what a subverted review can do; the reasons are in [docs/security.md](docs/security.md).
- **Headroom (see [docs/headroom.md](docs/headroom.md)) is a third-party dependency that sees every diff, log, issue body, and file read** before this action does. Set `headroom_enabled: false` if that trust addition is not wanted.

Full detail, including the self-modifying-workflow trap and exactly what each review-widening input (`fix_pr_metadata`, `resolve_stale_threads`, `verify_prior_findings`, `fix_ci_failures`, and the rest) exposes, is in [docs/security.md](docs/security.md).

## Review conventions and stack detection

Review mode looks for `CLAUDE.md`, then `AGENTS.md`, then `README.md` at the repository root, treats the first one found as authoritative, and tags every substantive finding `[policy]` (grounded in that document or a committed lint/formatter config) or `[stack-default]` (grounded in general convention for the stack alone). It also detects the stack automatically from files present (a `go.mod`, a `tsconfig.json`, `*.tf` files, and so on) and layers in matching guidance. Extend the prompts for one repository with `.github/claude/shared.md` and `.github/claude/<mode>.md`, without forking anything.

Full detection table, severity labels, and the repository-local instruction files: [docs/review-conventions.md](docs/review-conventions.md).

Review mode keeps a ledger of each pull request's review rounds in a comment of its own: the reviewed head and patch id, every finding with a stable id, its class and its status, and the invariants checked. Each round reads it first and records itself after, a later round reviews only the delta since the last reviewed head (the whole pull request again after a force push or rebase, with the reason given), and the action runs grep enumerators itself so a class is reported once with every instance; see [docs/review-ledger.md](docs/review-ledger.md).

## Versioning

Releases are automated by [`semantic-release`](https://semantic-release.gitbook.io/), triggered on every push to `main` that passes CI, and the moving `v1` tag is what consuming repositories reference. A Dependabot bump merged by auto-merge starts no push run, so `.github/workflows/release-bot-merges.yml` dispatches CI for it on a schedule. The upstream `anthropics/claude-code-action` dependency is pinned by commit SHA in `action.yml`, not by a tag, so an upstream tag move cannot change behaviour here without a commit in this repository. The pin is currently a commit of `ExaDev/claude-code-action-fork`, upstream plus two top-level inputs upstream lacks (`timeout_minutes`, and `prompt_file`, which carries the composed prompt as a file so a prompt over Linux's 128 KiB limit on one environment variable still starts); the comment on each `uses:` line names the branch and when to return to an upstream pin.

**The commit type you use is the release decision — get it right.** `commitlint.config.ts` and `release.config.ts` share one list (`commitTypes` in `release.config.ts`) mapping each conventional-commit type to a release level:

- **`feat:` → minor.** Use this for anything that changes what Claude is actually told, not just new capabilities in the traditional sense — a reworded review instruction, a new stack fragment, a new input, a new mode. A reworded prompt changes what every repository in the organisation gets told; that is not a patch even though no application code moved.
- **`fix:`, `docs:`, `refactor:`, `perf:`, `test:`, `build:`, `ci:`, `chore:`, `revert:` → patch.** A bug fix, a documentation correction, a security-motivated bump of the pinned upstream SHA — anything with no intended change in what Claude is told.
- **A commit footer of `BREAKING CHANGE:` → major.**

Never bundle a prompt change into a commit whose type says "no behavioural change" (e.g. `fix:` for a security-motivated SHA bump). Someone applying that release needs to be able to take it without also getting a change in review behaviour across the estate — split them into separate commits if both are needed in the same PR.

Automated Dependabot bumps of the pinned upstream SHA, the moving-`v1`-tag mechanics, and the organisation's wider SHA-pinning stance are in [docs/release-pipeline.md](docs/release-pipeline.md).

## Development

`npm run lint` / `npm run typecheck` / `npm run format:check` are the underlying commands; `turbo.json` wraps each in [Turborepo](https://turborepo.com)'s local task cache (single-package mode — this repository has no workspaces, just one `package.json`), so a rerun with nothing relevant changed completes from cache instead of re-executing `eslint`/`tsc`/`prettier` from scratch. `.github/workflows/ci.yml`'s `typecheck`/`lint`/`format` jobs route through `npx turbo run <task>` for the same reason. Invoke a task directly with `npx turbo run <task>` (or a plain `npm run <task>`, which skips the cache).

`npm test` runs `scripts/execution-scripts.test.sh`, which runs the execution-file scripts and the `action.yml` steps built on them (the credential chain's stop check, Resolve Claude Code result and turn-limit detection) against the fixture execution files in `scripts/test-fixtures/`, then `scripts/prompt-file.test.sh`, which runs Compose prompt with a prompt over Linux's 128 KiB limit on one environment variable and checks that every Claude Code attempt and retry receives it as a file path the runner can start a process with, never as text, then `scripts/review-ledger.test.sh`, which runs the review ledger script and the steps that read and write the ledger against a stub `gh`, then `scripts/dependabot-workflow.test.sh`, which runs the Dependabot workflow's Auto-merge steps outside a git repository against a stub `gh` that fails as `gh` does when no repository is named, then `scripts/headroom-setup.test.sh`, which runs the Start Headroom compression proxy step against stub `python3`, `pip`, `docker`, `curl` and `timeout` commands and checks that a stalled install fails and a failed metadata request is retried, then `scripts/headroom-pins.test.sh` and `scripts/headroom-pins.sh`, which fails when the `headroom_image` or `headroom_version` default in `action.yml` or a reusable workflow differs from the pin in the anchor file Dependabot bumps (see [Context compression (Headroom)](docs/headroom.md#context-compression-headroom)), then `scripts/public-repository-references.test.sh` and `scripts/public-repository-references.sh`, which fails when a tracked file names a GitHub repository that is not public (a public repository naming a private one discloses that it exists); CI's `test` job runs it too, with the workflow's own token for the lookups' rate limit. A term in prose that looks like `owner/repo` but is not a repository, and does not resolve to a public one, goes in `scripts/public-repository-references.not-repositories.txt`.

`action.yml`'s own `runs.steps` array cannot be linted by `actionlint` directly — that tool only understands workflow files (`on:`/`jobs:`), not a composite action's `inputs:`/`runs:` shape. To validate it anyway, wrap the steps array in a synthetic `workflow_call` reusable workflow whose `on.workflow_call.inputs` mirror `action.yml`'s own `inputs:` (giving `actionlint` a real `inputs.*`/`steps.*` context to resolve against, not just the file's raw YAML), then run `actionlint` against that synthetic file. There's no committed script for this — it's a five-line Python/PyYAML snippet run by hand (or by a reviewing agent) before a change to `action.yml` ships; see the git history of this repository's own review comments for a worked example if you need one.

## Layout

```text
action.yml                     Composite action: input validation, prompt composition, stack
                               detection, session-cache resume, credential fallback with
                               rate-limit retry, per-mode tool allowlists, pinned upstream
                               call, automatic fixes
turbo.json                     Turborepo task cache config (lint/typecheck/format:check)
scripts/execution-result.sh    Extracts the final result message from an upstream execution file; used
                               by the rate-limit retry gates and the failed-attempt diagnosis
scripts/attempt-stop.sh        Decides whether a failed attempt stops the credential chain (turn limit,
                               budget or structured-output retries, a fork step failing after the
                               run, a result the fork failed) and which session the turn-limit
                               wrap-up resumes
scripts/execution-file.sh      Clears the shared execution file and keeps each attempt's own copy
scripts/review-ledger.sh      Reads, checks, updates and renders review mode's ledger
                               (docs/review-ledger.md)
scripts/json-schema.jq        Validates JSON against the schemas under schemas/ in the runner
scripts/test-helpers.sh       Shared setup and step-extraction helpers for the test files
scripts/execution-scripts.test.sh  npm test: the scripts and steps above, over scripts/test-fixtures/
scripts/prompt-file.test.sh        npm test: a prompt over the environment limit reaches every attempt
                               as a file
scripts/review-ledger.test.sh      npm test: the review ledger and its steps
scripts/dependabot-workflow.test.sh  npm test: the Dependabot workflow's Auto-merge steps, run with
                               no checkout against a stub gh
scripts/headroom_fetch.py      The bounded, retried request the Headroom setup step reads PyPI and
                               registries with
scripts/headroom-setup.test.sh npm test: the Headroom setup step's limits and retries, against stubs
scripts/headroom-pins.sh       npm test: fails when action.yml's or a reusable workflow's Headroom
                               defaults differ from docker/ and python/ anchors; .test.sh tests it
scripts/public-repository-references.sh  npm test: fails when a tracked file names a repository that
                               is not public; .test.sh tests it against a stub curl
commitlint.config.ts           Conventional-commit enforcement (local hook + CI)
release.config.ts              semantic-release config; scripts/move-major-tag.mts is its
                               local plugin that moves the moving vN tag after each release
lint-staged.config.js          Deliberately .js, not .ts -- see its own header comment
.github/dependabot.yml         Dependabot config: daily npm, github-actions, docker and pip scans,
                               7-day cooldown, minor and patch updates grouped, each major alone
.github/workflows/
  ci.yml                       commitlint, actionlint, typecheck, lint, format, release
  review.yml                   Reusable workflow, contents:read + pull-requests:write
  triage.yml                   Reusable workflow, contents:read + issues:write
  interactive.yml              Reusable workflow, write scopes, trigger-phrase gated
  dependabot.yml               Investigates, reviews, and auto-merges upstream bump PRs
  claude-review.yml            This repository's own dogfooding review trigger
  claude-triage.yml            This repository's own dogfooding triage trigger
  claude-interactive.yml       This repository's own dogfooding @claude trigger
prompts/
  shared/base.md               Applies to every mode
  review/base.md                Review instructions
  review/stacks/*.md           Per-stack review guidance
  triage/base.md               Triage instructions
  interactive/base.md          Interactive instructions
examples/                      Caller workflows to copy into a consuming repository
  direct/                      Direct (composite-action-step) form of the same examples
schemas/                       JSON schemas: structured_review_summary's --json-schema, and the
                               review ledger
```

Prompt layering order, in full: `prompts/shared/base.md`, then the mode's `base.md`, then any matched stack fragments (review only), then a generated section stating which conventions document exists and how to tag findings, then `.github/claude/shared.md` and `.github/claude/<mode>.md` from the calling repository, then a generated section of facts about the run, then (review mode only) the review ledger's record of earlier rounds. The composed prompt stays in a file in the runner's temporary directory and every Claude Code attempt receives that file's path as `prompt_file`, so its size, which a review's diff sets, is bounded by disk rather than by the 128 KiB Linux allows one environment variable.

`mode: generic` skips all of the above: its `prompt_file` input becomes the entire prompt, verbatim — see [`prompt_file`](docs/calling-and-options.md#extended-options) on `action.yml`.

## References

- [docs/adopting.md](docs/adopting.md): why this action exists, full adoption steps for both the reusable-workflow and direct forms, and the copy-paste prompt for handing setup to an agent.
- [docs/credentials.md](docs/credentials.md): the multi-credential fallback chain, retrying a genuine rate limit against the same credential, and diagnosing why a run failed.
- [docs/headroom.md](docs/headroom.md): the optional context-compression proxy, its install methods, and where its savings are reported.
- [docs/modes-and-permissions.md](docs/modes-and-permissions.md): full token scopes and tool allowlists per mode, review states, automatic fixes, and escalating blocked findings to issues.
- [docs/security.md](docs/security.md): the full security model behind the Security section above.
- [docs/review-conventions.md](docs/review-conventions.md): policy-versus-stack-default tagging, severity labels, repository-local instructions, and the stack-detection table.
- [docs/review-ledger.md](docs/review-ledger.md): the record review mode keeps between rounds, where it is stored and why, and what the reviewer can and cannot change in it.
- [docs/calling-and-options.md](docs/calling-and-options.md): calling the composite action directly, every extended input, and triage's native-metadata behaviour.
- [docs/release-pipeline.md](docs/release-pipeline.md): the automated Dependabot upstream-bump pipeline and the organisation's SHA-pinning stance.
