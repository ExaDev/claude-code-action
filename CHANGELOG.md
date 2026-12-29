## [1.25.3](https://github.com/ExaDev/claude-code-action/compare/v1.25.2...v1.25.3) (2026-12-29)

### Bug Fixes

- **release:** list every releasing commit type in notes ([6c92f99](https://github.com/ExaDev/claude-code-action/commit/6c92f994041d8fd50e6608c825a4948a1b790e67))
- **release:** run the release notes check where packages are installed ([9450259](https://github.com/ExaDev/claude-code-action/commit/94502594e9d46ec81622d993bcf2ed200bffbb1b))

### Build System

- **deps-dev:** bump @anthropic-ai/claude-code from 2.1.352 to 2.1.354 ([9137386](https://github.com/ExaDev/claude-code-action/commit/91373867506cfa224b4180e6458aceb6bdc5d2d4))
- **deps-dev:** bump lint-staged ([4e3f367](https://github.com/ExaDev/claude-code-action/commit/4e3f367b5edf0e4ee44aa8f55baf2ea7fe0835f3))

## [1.25.2](https://github.com/ExaDev/claude-code-action/compare/v1.25.1...v1.25.2) (2026-12-28)

### Bug Fixes

- **headroom:** allow a slow runner longer before stopping setup ([afd6822](https://github.com/ExaDev/claude-code-action/commit/afd6822c480ccae584d15adb52d28e4e116b06de))
- **headroom:** bound the setup commands and retry release-age requests ([ffc6f43](https://github.com/ExaDev/claude-code-action/commit/ffc6f43a7fba42063cfd24a26a186f1f08aa1c05)), closes [ExaDev/claude-code-action#271](https://github.com/ExaDev/claude-code-action/issues/271) [ExaDev/claude-code-action#268](https://github.com/ExaDev/claude-code-action/issues/268)
- **headroom:** isolate the setup python calls from the checkout ([5c98706](https://github.com/ExaDev/claude-code-action/commit/5c987063e92274005e94d92bc5b998f3347878ec))

## [1.25.1](https://github.com/ExaDev/claude-code-action/compare/v1.25.0...v1.25.1) (2026-12-27)

## [1.25.0](https://github.com/ExaDev/claude-code-action/compare/v1.24.2...v1.25.0) (2026-11-27)

### Bug Fixes

- **review:** record nothing, not a failed job, for an update the ledger refuses ([ff70905](https://github.com/ExaDev/claude-code-action/commit/ff70905c465b9dcee8d3b81efdbee94b6d8c8f12))

### Features

- **review:** send an update the ledger refuses back for its repair turn ([a9afe48](https://github.com/ExaDev/claude-code-action/commit/a9afe48c3cd1b4cbb5979e7fecdbb843d1634bf3))
- **review:** tell the reviewer a finding is never both reported and given a status ([02ba099](https://github.com/ExaDev/claude-code-action/commit/02ba0995dc55b1786583a7acbe8877ef547d60b2))

## [1.24.2](https://github.com/ExaDev/claude-code-action/compare/v1.24.1...v1.24.2) (2026-11-13)

## [1.24.1](https://github.com/ExaDev/claude-code-action/compare/v1.24.0...v1.24.1) (2026-11-12)

### Bug Fixes

- **review:** pass the composed prompt to Claude Code as a file ([c3b0689](https://github.com/ExaDev/claude-code-action/commit/c3b0689c2a7650ba4a2f163f48e9a1f64c55e8c6)), closes [#198](https://github.com/ExaDev/claude-code-action/issues/198)

## [1.24.0](https://github.com/ExaDev/claude-code-action/compare/v1.23.0...v1.24.0) (2026-11-11)

### Bug Fixes

- **examples:** fail a dispatched review when the pull request lookup fails ([5b180da](https://github.com/ExaDev/claude-code-action/commit/5b180da118ed66428f1191346ddc655be45e30ae))
- **review:** give a dispatched review its base branch and head commit ([e98e0e8](https://github.com/ExaDev/claude-code-action/commit/e98e0e860beb8b9d0843b2dd197ab07175e5af72))

### Features

- **examples:** let the direct review example be dispatched for a pull request ([ed17b32](https://github.com/ExaDev/claude-code-action/commit/ed17b3251e4b0363d24f7452abf4d3ba993591d4))

## [1.23.0](https://github.com/ExaDev/claude-code-action/compare/v1.22.8...v1.23.0) (2026-11-11)

### Features

- **review:** give an invalid ledger update one structured repair turn ([2fc25a3](https://github.com/ExaDev/claude-code-action/commit/2fc25a33a845246677cf2230ff8461121774e62b)), closes [#192](https://github.com/ExaDev/claude-code-action/issues/192)

## [1.22.8](https://github.com/ExaDev/claude-code-action/compare/v1.22.7...v1.22.8) (2026-11-10)

### Bug Fixes

- **headroom:** check the reusable workflows' Headroom defaults against the anchors ([63f60a4](https://github.com/ExaDev/claude-code-action/commit/63f60a4d31b55235ba0afc8bf292e960311994d7))

## [1.22.7](https://github.com/ExaDev/claude-code-action/compare/v1.22.6...v1.22.7) (2026-11-10)

### Bug Fixes

- **dependabot:** name the repository when the Auto-merge job calls gh ([118520a](https://github.com/ExaDev/claude-code-action/commit/118520a7d56c7959441de338025c7e557401498d))
- **dependabot:** withdraw auto-merge when a bump is no longer enabled or eligible ([49f9f89](https://github.com/ExaDev/claude-code-action/commit/49f9f89063e738657c02aee4d4e4b58768b6be48))

## [1.22.6](https://github.com/ExaDev/claude-code-action/compare/v1.22.5...v1.22.6) (2026-11-10)

## [1.22.5](https://github.com/ExaDev/claude-code-action/compare/v1.22.4...v1.22.5) (2026-11-10)

## [1.22.4](https://github.com/ExaDev/claude-code-action/compare/v1.22.3...v1.22.4) (2026-11-10)

## [1.22.3](https://github.com/ExaDev/claude-code-action/compare/v1.22.2...v1.22.3) (2026-11-10)

## [1.22.2](https://github.com/ExaDev/claude-code-action/compare/v1.22.1...v1.22.2) (2026-11-10)

## [1.22.1](https://github.com/ExaDev/claude-code-action/compare/v1.22.0...v1.22.1) (2026-11-10)

## [1.22.0](https://github.com/ExaDev/claude-code-action/compare/v1.21.0...v1.22.0) (2026-11-10)

### Bug Fixes

- **review:** fetch the head's history before the ancestry check in a shallow checkout ([8392470](https://github.com/ExaDev/claude-code-action/commit/8392470b8d301ad8959e95e923f6a035b8c82cff)), closes [#176](https://github.com/ExaDev/claude-code-action/issues/176)

### Features

- **review:** re-review the delta since the last reviewed head with the ledger ([d6c0612](https://github.com/ExaDev/claude-code-action/commit/d6c0612cefab98813c9b7148dfc9c937ccc3a337)), closes [#176](https://github.com/ExaDev/claude-code-action/issues/176)

## [1.21.0](https://github.com/ExaDev/claude-code-action/compare/v1.20.0...v1.21.0) (2026-11-10)

### Bug Fixes

- **review:** name the commit the read step could not fetch from origin ([1b54659](https://github.com/ExaDev/claude-code-action/commit/1b54659f7993b85f85bf890beec329f7dd67c1fb)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)
- **review:** record a class the repository promotes once, as the repository's ([8b9e349](https://github.com/ExaDev/claude-code-action/commit/8b9e3498dd6d0eab34a4776d8b9bd793edb19edf)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)
- **review:** refuse a repository invariants file that lists a class key twice ([97090ba](https://github.com/ExaDev/claude-code-action/commit/97090ba1eebc6782a9ad4fc331261e36760146f5)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)
- **review:** stop telling the reviewer a gone instance stays open if reported again ([b9b18e5](https://github.com/ExaDev/claude-code-action/commit/b9b18e5fcaa18bde2300d251ddace67350d75dd8)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)

### Features

- **review:** derive invariants and enumerate their instances before reviewing ([2ba2198](https://github.com/ExaDev/claude-code-action/commit/2ba2198b4929b1e61abfe866dd56fbedaa5e9d1c)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)

## [1.20.0](https://github.com/ExaDev/claude-code-action/compare/v1.19.1...v1.20.0) (2026-11-10)

### Bug Fixes

- **review:** make the ledger unavailable, not the review failed, when GitHub reads fail ([2a7edd5](https://github.com/ExaDev/claude-code-action/commit/2a7edd506912506c8902f30ec48e96bcd3406028)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)
- **review:** read the ledger update the reviewer wrote anywhere in its own messages ([c191a49](https://github.com/ExaDev/claude-code-action/commit/c191a495067f056e690daac89a01cca79dd55cda)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)
- **review:** stop on a ledger comment whose data block cannot be read ([415f5f6](https://github.com/ExaDev/claude-code-action/commit/415f5f6c00793917dd7b7352b41d8ad02cec032e)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)
- **review:** write the ledger step summary without a fallback path ([841cca8](https://github.com/ExaDev/claude-code-action/commit/841cca8d154b33dae08c52d55999fc1d59b38e3e))

### Features

- **review:** keep a review ledger of reviewed heads, findings and invariants ([cb04130](https://github.com/ExaDev/claude-code-action/commit/cb0413094acded8e26be6c47e99a7141aecd8468)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)

## [1.19.1](https://github.com/ExaDev/claude-code-action/compare/v1.19.0...v1.19.1) (2026-11-09)

### Bug Fixes

- keep the repository check from looking up its own made-up names ([b39b1da](https://github.com/ExaDev/claude-code-action/commit/b39b1dad8bb6b3d9693e958fcc2ab00f93b39915))

## [1.19.0](https://github.com/ExaDev/claude-code-action/compare/v1.18.0...v1.19.0) (2026-11-05)

### Bug Fixes

- describe intentional federation proxy bypass ([b5e7882](https://github.com/ExaDev/claude-code-action/commit/b5e78822593f8d31836e90421569d5298c73078c))

### Features

- support federated credential fallback ([c791fac](https://github.com/ExaDev/claude-code-action/commit/c791fac729bd87c69b2fcc5b1eefaa8abef911ab))

## [1.18.0](https://github.com/ExaDev/claude-code-action/compare/v1.17.2...v1.18.0) (2026-11-02)

### Features

- **review:** never add or change an issue reference or closing keyword in a PR description ([5bff32a](https://github.com/ExaDev/claude-code-action/commit/5bff32ad99933ecdfe3b5b7a432176048aa7fa07))

## [1.17.2](https://github.com/ExaDev/claude-code-action/compare/v1.17.1...v1.17.2) (2026-10-31)

## [1.17.1](https://github.com/ExaDev/claude-code-action/compare/v1.17.0...v1.17.1) (2026-10-29)

## [1.17.0](https://github.com/ExaDev/claude-code-action/compare/v1.16.5...v1.17.0) (2026-10-25)

### Features

- **triage:** merge the triage summary into the issue body in the action, not through the model ([68a5896](https://github.com/ExaDev/claude-code-action/commit/68a589640e7e992482e073262ad345e3b065e4f0))

## [1.16.5](https://github.com/ExaDev/claude-code-action/compare/v1.16.4...v1.16.5) (2026-10-17)

### Bug Fixes

- pin the fork commit that wires timeout_minutes at the top level ([c1c1798](https://github.com/ExaDev/claude-code-action/commit/c1c179887993320f598ee400ace268e53bdf2f08))

## [1.16.4](https://github.com/ExaDev/claude-code-action/compare/v1.16.3...v1.16.4) (2026-10-17)

### Bug Fixes

- detect a turn-limit hit from the SDK result subtype ([93ac6ba](https://github.com/ExaDev/claude-code-action/commit/93ac6ba59f2874887e5e591046a954f49c95da9e))
- let an attempt that stopped at its turn limit reach the wrap-up ([060748a](https://github.com/ExaDev/claude-code-action/commit/060748a6fad8823c86bf47fb34147223832951d1))
- name each way an attempt can finish and still fail the chain ([46b1a7a](https://github.com/ExaDev/claude-code-action/commit/46b1a7a4380b8417d334bdd968c35d4d79f44811))
- pass the provider and federation inputs to every follow-on call ([6f4f30c](https://github.com/ExaDev/claude-code-action/commit/6f4f30ce99831264696c5869e44e93cf298148cc))
- stop the credential chain for every attempt that ran Claude Code and failed ([6c0370d](https://github.com/ExaDev/claude-code-action/commit/6c0370d5ea6729d879031c70e880973c51b3517a))
- stop the credential chain once an attempt succeeds ([314a2e0](https://github.com/ExaDev/claude-code-action/commit/314a2e0b8ce858fa972f43d95353c6a370bfeaac))

## [1.16.3](https://github.com/ExaDev/claude-code-action/compare/v1.16.2...v1.16.3) (2026-10-05)

### Bug Fixes

- keep eslint out of the turbo cache directory ([1dbeed8](https://github.com/ExaDev/claude-code-action/commit/1dbeed8bba89adb2cc631e86c6d847c53694623d))

## [1.16.2](https://github.com/ExaDev/claude-code-action/compare/v1.16.1...v1.16.2) (2026-10-01)

### Bug Fixes

- **dogfood:** review stacked pull requests again after a base retarget ([8ad5d01](https://github.com/ExaDev/claude-code-action/commit/8ad5d019f016832146e851eed9ed5945af1cac4a)), closes [#112](https://github.com/ExaDev/claude-code-action/issues/112)

## [1.16.1](https://github.com/ExaDev/claude-code-action/compare/v1.16.0...v1.16.1) (2026-09-30)

### Bug Fixes

- review stacked pull requests again after their base is retargeted ([36fb371](https://github.com/ExaDev/claude-code-action/commit/36fb371a91d5d5f0ecc89189e2b37264b34a6add)), closes [#110](https://github.com/ExaDev/claude-code-action/issues/110)

## [1.16.0](https://github.com/ExaDev/claude-code-action/compare/v1.15.2...v1.16.0) (2026-09-27)

### Bug Fixes

- temporarily pin every Claude Code invocation to ExaDev/claude-code-action-fork ([6733b2d](https://github.com/ExaDev/claude-code-action/commit/6733b2d570d51e6850bf548b922713539aacfeae)), closes [#1863](https://github.com/ExaDev/claude-code-action/issues/1863)

### Features

- add timeout_minutes passthrough input ([df7e4eb](https://github.com/ExaDev/claude-code-action/commit/df7e4eb02dfe11f22185d0ca02f028c658d1bd05))

## [1.15.2](https://github.com/ExaDev/claude-code-action/compare/v1.15.1...v1.15.2) (2026-09-26)

## [1.15.1](https://github.com/ExaDev/claude-code-action/compare/v1.15.0...v1.15.1) (2026-09-26)

## [1.15.0](https://github.com/ExaDev/claude-code-action/compare/v1.14.0...v1.15.0) (2026-09-20)

### Bug Fixes

- **examples:** pass the generic demo's model output through the environment ([d6ef898](https://github.com/ExaDev/claude-code-action/commit/d6ef89810cf084dbceaccd3a3bd773367d6458ac))
- **generic:** never resume a session, post a progress comment, or wrap up in generic mode ([c8f8c72](https://github.com/ExaDev/claude-code-action/commit/c8f8c720d45b6b39b5e66d587f7c415d5dacf6ad))

### Features

- expose the final result text as a result output ([49456e2](https://github.com/ExaDev/claude-code-action/commit/49456e272166555c7240fcc8fda1638b334d517e))

## [1.14.0](https://github.com/ExaDev/claude-code-action/compare/v1.13.0...v1.14.0) (2026-09-20)

### Bug Fixes

- **examples:** allow only the intended events in the triage job condition ([8ff6b56](https://github.com/ExaDev/claude-code-action/commit/8ff6b56ef2d65358e3f240b1712fa678cb756494))

### Features

- **examples:** let the triage examples and this repository's own triage run on demand ([ab702b5](https://github.com/ExaDev/claude-code-action/commit/ab702b57aafd6f8e082e6cc32ec0e1f083a296a4))
- **triage:** accept an issue number so a caller can dispatch triage by hand ([b0f5d0b](https://github.com/ExaDev/claude-code-action/commit/b0f5d0b394063e9b53d6118f0472fbc78f63b8df))

## [1.13.0](https://github.com/ExaDev/claude-code-action/compare/v1.12.5...v1.13.0) (2026-09-20)

### Bug Fixes

- **triage:** fall back to issue types seen on existing issues when the organisation lookup fails ([35ef78e](https://github.com/ExaDev/claude-code-action/commit/35ef78e0ad5f21c7d6528f130d217d481764ef67))
- **triage:** pass comment and body text inline and sub-issue ids as integers ([fba8fde](https://github.com/ExaDev/claude-code-action/commit/fba8fded87499aa0a0029aace54f9d4fa304b518))

### Features

- list the allowed and denied tools in the composed prompt ([bbba000](https://github.com/ExaDev/claude-code-action/commit/bbba000a8807424dca671d931684712585df961c))
- report how many tool calls the runner rejected in each run ([f18d58c](https://github.com/ExaDev/claude-code-action/commit/f18d58cc61114549fe3f4b09d50219f496de66b4))
- **review:** tell the reviewer how its shell commands are checked ([96a7454](https://github.com/ExaDev/claude-code-action/commit/96a7454b9d9bc6cfb920ed9838349ecba06f1086))
- **triage:** confine writes to the triggering issue apart from relationship links ([32b39d6](https://github.com/ExaDev/claude-code-action/commit/32b39d693473a233c2a1ea336943abc84d4d1119))
- **triage:** give the exact call for recording a native blocked-by relationship ([9aefc83](https://github.com/ExaDev/claude-code-action/commit/9aefc83220ad9350bbc8eb6b2ceee21bfdf61b03))

## [1.12.5](https://github.com/ExaDev/claude-code-action/compare/v1.12.4...v1.12.5) (2026-09-20)

### Bug Fixes

- **ci:** serialise this repository's own triage runs per issue ([7f46205](https://github.com/ExaDev/claude-code-action/commit/7f46205f8c6f5104ce8f6795cc28201e2a3d88b3))
- **examples:** make the triage examples able to re-triage, serialise per issue and name allowed bots ([8aa93d1](https://github.com/ExaDev/claude-code-action/commit/8aa93d17a61f8770881f42cbf25081b11aa5660f))

## [1.12.4](https://github.com/ExaDev/claude-code-action/compare/v1.12.3...v1.12.4) (2026-09-20)

## [1.12.3](https://github.com/ExaDev/claude-code-action/compare/v1.12.2...v1.12.3) (2026-09-20)

### Bug Fixes

- **action:** redact secret-shaped text from a failed attempt's diagnosis ([8071592](https://github.com/ExaDev/claude-code-action/commit/8071592e68785fe9d4b71630c6cb8726d5bb005f))
- **action:** report why an attempt failed and read the rate-limit gate from the real result message ([16f604c](https://github.com/ExaDev/claude-code-action/commit/16f604cbb0620c0718f7ca4f07954080d655bb98))

## [1.12.2](https://github.com/ExaDev/claude-code-action/compare/v1.12.1...v1.12.2) (2026-09-17)

### Bug Fixes

- **review:** surface the head commit so a resumed session can't mistake a re-review for a repeat ([8ddf085](https://github.com/ExaDev/claude-code-action/commit/8ddf0853427f461fff78b7dab9c293f8d0885b19))

## [1.12.1](https://github.com/ExaDev/claude-code-action/compare/v1.12.0...v1.12.1) (2026-09-14)

### Bug Fixes

- convert semantic-release plugin scripts to TypeScript ([a56efbd](https://github.com/ExaDev/claude-code-action/commit/a56efbd6d6a97745aa82496cb7429ec558d9fcd8))
- cover .mts files in the pre-commit lint-staged glob ([6129db6](https://github.com/ExaDev/claude-code-action/commit/6129db62bf445f3787f11e1e8f2d7617cb4b0d3e))

## [1.12.0](https://github.com/ExaDev/claude-code-action/compare/v1.11.0...v1.12.0) (2026-09-11)

### Bug Fixes

- **action:** define COMMENT_ID before referencing it in the progress-comment step ([cb438b7](https://github.com/ExaDev/claude-code-action/commit/cb438b7240de0899ff399050436ac8129c2d3a7e))

### Features

- **action:** retry the same credential once on a genuine short-lived rate limit ([985aa0e](https://github.com/ExaDev/claude-code-action/commit/985aa0e4d3e11d2cb18662178c3a85def96571d3))
- **review:** let review mode convert a pull request to draft when it is genuinely unfinished ([1a47695](https://github.com/ExaDev/claude-code-action/commit/1a47695606ab2e942f84f365090abe1a675ce7f9))

## [1.11.0](https://github.com/ExaDev/claude-code-action/compare/v1.10.2...v1.11.0) (2026-09-11)

### Features

- escalate unposted findings to issues and record wrap-up failures in the step summary ([482937d](https://github.com/ExaDev/claude-code-action/commit/482937dc91045769a4176973a9c94ddf1eff485e))

## [1.10.2](https://github.com/ExaDev/claude-code-action/compare/v1.10.1...v1.10.2) (2026-09-10)

### Bug Fixes

- **examples:** grant id-token: write in the direct-form triage example ([d2705fa](https://github.com/ExaDev/claude-code-action/commit/d2705fa5af1a89674440f3ae55d0f62b95799d06))
- **triage:** count real comments across pages and exclude Headroom's own comment ([f2f279b](https://github.com/ExaDev/claude-code-action/commit/f2f279b109986778df0bbc53bf23ed1e314c11a0))
- **triage:** filter counted comments by this run's own actor identity ([e93cb45](https://github.com/ExaDev/claude-code-action/commit/e93cb45b9523d476a0d9a2e535e7d110c0bb5f2b))
- **triage:** use claude[bot] as the expected identity when github_token is empty ([ac3dd87](https://github.com/ExaDev/claude-code-action/commit/ac3dd875be7839f0ebf02c84603489d150bc6437))
- **triage:** verify a comment or body marker landed before calling a run successful ([fd8fd7d](https://github.com/ExaDev/claude-code-action/commit/fd8fd7dfa9a93a4470ed3e9801ef65c178562e54))
- **triage:** verify against a run-start timestamp, not the progress comment's id ([4e9e82c](https://github.com/ExaDev/claude-code-action/commit/4e9e82c0c1fb9b73304f36695c05213933eda646))

## [1.10.1](https://github.com/ExaDev/claude-code-action/compare/v1.10.0...v1.10.1) (2026-09-10)

### Bug Fixes

- **action:** fail loudly when the OIDC workflow-file check silently skips a run ([5dd712b](https://github.com/ExaDev/claude-code-action/commit/5dd712bfb7020eb265bce8c835ccc524a35c7128))

## [1.10.0](https://github.com/ExaDev/claude-code-action/compare/v1.9.1...v1.10.0) (2026-09-10)

### Bug Fixes

- **headroom:** stop the proxy after every call site that can still need it ([31ca969](https://github.com/ExaDev/claude-code-action/commit/31ca969793dc3bb7ea16b3275689ee743e6f5989))
- **headroom:** use the newest, not oldest, PyPI file upload time for the age gate ([49562cf](https://github.com/ExaDev/claude-code-action/commit/49562cf5eec85d320179d8c538a975952e46bbac))

### Features

- **headroom:** enable context compression by default ([7f9f908](https://github.com/ExaDev/claude-code-action/commit/7f9f908f1019fad4cea6b7e5b7dd0338407a8d0c))

## [1.9.1](https://github.com/ExaDev/claude-code-action/compare/v1.9.0...v1.9.1) (2026-09-10)

### Bug Fixes

- **headroom:** render savings as a markdown table instead of a dense sentence ([2ce3f6b](https://github.com/ExaDev/claude-code-action/commit/2ce3f6bba71c009f69c6e7429921684c3a5e8ec1))

## [1.9.0](https://github.com/ExaDev/claude-code-action/compare/v1.8.2...v1.9.0) (2026-09-10)

### Features

- **headroom:** report an aggregate token-volume-weighted compression percentage ([9e1d8db](https://github.com/ExaDev/claude-code-action/commit/9e1d8dbb092ae1c9cd0eed46b7f2a04208f7336d))

## [1.8.2](https://github.com/ExaDev/claude-code-action/compare/v1.8.1...v1.8.2) (2026-09-10)

## [1.8.1](https://github.com/ExaDev/claude-code-action/compare/v1.8.0...v1.8.1) (2026-09-10)

## [1.8.0](https://github.com/ExaDev/claude-code-action/compare/v1.7.0...v1.8.0) (2026-09-10)

### Bug Fixes

- **headroom:** discover the docker registry's real token realm ([98aedae](https://github.com/ExaDev/claude-code-action/commit/98aedaecd21b5b27344c70b62643dc34a16122ec))

### Features

- **headroom:** enforce the same 7-day minimum release age for docker ([1b79aa5](https://github.com/ExaDev/claude-code-action/commit/1b79aa55859715d0ad881f7c861165c5fd98580f))

## [1.7.0](https://github.com/ExaDev/claude-code-action/compare/v1.6.0...v1.7.0) (2026-09-10)

### Bug Fixes

- **headroom:** parse PyPI's Z-suffixed timestamp on Python <3.11 ([a51b120](https://github.com/ExaDev/claude-code-action/commit/a51b12015c2bf82399f5a8e55cafb31a4fc502f9))

### Features

- **headroom:** enforce a 7-day minimum release age for the pip install ([c342222](https://github.com/ExaDev/claude-code-action/commit/c34222241916b7252889a4fbc915dbaf683a0c74))

## [1.6.0](https://github.com/ExaDev/claude-code-action/compare/v1.5.0...v1.6.0) (2026-09-10)

### Bug Fixes

- **headroom:** escalate to SIGKILL when stopping the pip-installed proxy ([d3c15ac](https://github.com/ExaDev/claude-code-action/commit/d3c15acdc6259e3fd5b796d29dc478ca354b3b07))

### Features

- **headroom:** default to pip instead of Docker, with a toggle ([aaa7a93](https://github.com/ExaDev/claude-code-action/commit/aaa7a9391f9b37a5f101fe85f30e7c7b207f3149))

## [1.5.0](https://github.com/ExaDev/claude-code-action/compare/v1.4.1...v1.5.0) (2026-09-09)

### Bug Fixes

- **headroom:** dedupe the savings comment and document field provenance ([d1167c6](https://github.com/ExaDev/claude-code-action/commit/d1167c6aa182bdbd5e1b903466a1982d5dfb8c91))

### Features

- **headroom:** add headroom_show_savings to post stats on the PR ([4c687e1](https://github.com/ExaDev/claude-code-action/commit/4c687e1351ee6e72f48b5ecedcd309dedef54f25))
- **headroom:** surface token savings on the run, not just as an output ([cbad87d](https://github.com/ExaDev/claude-code-action/commit/cbad87d0a0b31df09696c136e989b6eae2e06dfa))

## [1.4.1](https://github.com/ExaDev/claude-code-action/compare/v1.4.0...v1.4.1) (2026-09-09)

## [1.4.0](https://github.com/ExaDev/claude-code-action/compare/v1.3.0...v1.4.0) (2026-09-09)

### Bug Fixes

- unblock the headroom smoke test's own OIDC and comment permissions ([ec134b0](https://github.com/ExaDev/claude-code-action/commit/ec134b0c923be530665970276589e6e0dd4f34f6))
- use a single redirect block in the headroom smoke test summary ([9a00437](https://github.com/ExaDev/claude-code-action/commit/9a004378a08112e816db5bd2536a1f6d67c103b1))

### Features

- **headroom:** run a local Headroom proxy in front of the Anthropic API ([5e54d9e](https://github.com/ExaDev/claude-code-action/commit/5e54d9e494047e79cfab21bf1f4f66bf9448c3d4))

## [1.3.0](https://github.com/ExaDev/claude-code-action/compare/v1.2.0...v1.3.0) (2026-09-09)

### Features

- **examples:** gate review on whether the event changed anything ([7736007](https://github.com/ExaDev/claude-code-action/commit/7736007aa5ea470145460984acfd8a835e3061ce))

## [1.2.0](https://github.com/ExaDev/claude-code-action/compare/v1.1.3...v1.2.0) (2026-09-04)

### Bug Fixes

- **generic:** pass github_token in the direct example to skip OIDC App-token minting ([6b49270](https://github.com/ExaDev/claude-code-action/commit/6b49270b554fcd011e8cd06494866424f8785f9f))

### Features

- **generic:** add direct-call example for generic mode ([6f8ee76](https://github.com/ExaDev/claude-code-action/commit/6f8ee76ad1090f4b0925530aafda9d3abf8691ea))
- **generic:** add generic mode with prompt_file input ([cd20856](https://github.com/ExaDev/claude-code-action/commit/cd20856e7a9a2fcba1f2e1f42bbed3c9394c8bd9))

## [1.1.3](https://github.com/ExaDev/claude-code-action/compare/v1.1.2...v1.1.3) (2026-09-04)

### Bug Fixes

- delete the progress comment once real output exists, dedupe reposts ([886ec7c](https://github.com/ExaDev/claude-code-action/commit/886ec7c42e666555c13a216345e9e1a682dcd7b4))
- never adopt an existing progress comment, only ever delete stale ones ([ff58947](https://github.com/ExaDev/claude-code-action/commit/ff58947fafce85b7b614d4976666dbd92d5a79be))
- only reuse a terminal-failed progress comment, never a pending one ([4b1647c](https://github.com/ExaDev/claude-code-action/commit/4b1647c9ea5c99f452957c966af57c4b5d855479))

## [1.1.2](https://github.com/ExaDev/claude-code-action/compare/v1.1.1...v1.1.2) (2026-09-04)

### Bug Fixes

- correct the Node version needed for unflagged type stripping ([92886b8](https://github.com/ExaDev/claude-code-action/commit/92886b825d6b7f87377e1ec062d01f51199b0be4))
- raise engines.node floor to match lint-staged's own requirement ([a27b95a](https://github.com/ExaDev/claude-code-action/commit/a27b95ace49ef874fd81ffe9910a16b6e04f09f1))

### Reverts

- Revert "chore: give CI jobs headroom for a slower npm ci under Node 24" ([f6c75c4](https://github.com/ExaDev/claude-code-action/commit/f6c75c4534e6f6475c34fe071ac6e9c31337e400))
- Revert "chore: raise Node baseline to >=23.6" ([2f77c3e](https://github.com/ExaDev/claude-code-action/commit/2f77c3ebdb08eeb240a3886a10fd28366236df07))

## [1.1.1](https://github.com/ExaDev/claude-code-action/compare/v1.1.0...v1.1.1) (2026-09-03)

### Bug Fixes

- **interactive:** check the right actor per event, restore allowed_bots ([9f48f86](https://github.com/ExaDev/claude-code-action/commit/9f48f86aae8802e11a9760e9e1fcdc8235b702bd))
- **interactive:** correct a false safety claim about the deny list ([b8f88e2](https://github.com/ExaDev/claude-code-action/commit/b8f88e2b890dc6d20b081f6b670c7e8fa33e5f19))
- **interactive:** grant bare Bash instead of an enumerated allowlist ([50bf557](https://github.com/ExaDev/claude-code-action/commit/50bf557ecc0fc937603fe9396e9307079108cdad))
- **interactive:** skip bot-authored events before the trigger check ([4be7e3f](https://github.com/ExaDev/claude-code-action/commit/4be7e3fd2f8fd50f21752df286c4ba0108401f1a))

## [1.1.0](https://github.com/ExaDev/claude-code-action/compare/v1.0.0...v1.1.0) (2026-09-03)

### Bug Fixes

- **lint:** exclude the generated CHANGELOG.md from markdown lint ([a86559a](https://github.com/ExaDev/claude-code-action/commit/a86559a5a5c5f0fbb993e0fbd2e600c53864a4aa))
- **prompts:** exclude gh api from what counts as an issue-creation tool ([e69ad48](https://github.com/ExaDev/claude-code-action/commit/e69ad48b6c1ce2676768f224fdb6849ec1a0c186))
- **prompts:** make the out-of-scope issue-filing instruction mode-aware ([4512030](https://github.com/ExaDev/claude-code-action/commit/451203073a1185b0062f850074351e55c95d40c4))

### Features

- **prompts:** add a closing-keyword pass to the title/description fix ([b36b935](https://github.com/ExaDev/claude-code-action/commit/b36b935d72c0e505434b5ee60787999e8f98b0ab))
- **prompts:** add a Conduct section to interactive mode ([794ae49](https://github.com/ExaDev/claude-code-action/commit/794ae4943e8bdd9db51c7dc01894ae6028422a08))
- **prompts:** restore hallucinated-API and Streisand-artefact review checks ([fd67916](https://github.com/ExaDev/claude-code-action/commit/fd679164481777a9be337ec0423df945e76e4cb0))

## 1.0.0 (2026-09-03)

### Bug Fixes

- **action:** allow gh api graphql commands in review mode ([a8f17c5](https://github.com/ExaDev/claude-code-action/commit/a8f17c5a658ca6f8824a63cbd9e8293ca5df303b))
- **action:** use Claude App token by default for claude[bot] identity ([db0bfe7](https://github.com/ExaDev/claude-code-action/commit/db0bfe72fdbec9ecec5a742d4c31a0a7dffa3729))
- add the missing format-changelog semantic-release plugin ([84bf62a](https://github.com/ExaDev/claude-code-action/commit/84bf62ae3a5bd05ea1ee0ee42294f8b033d1955f))
- address review feedback on upstream-sync workflow ([7c6a035](https://github.com/ExaDev/claude-code-action/commit/7c6a035803bf3fcb5aff8fae39c17fa257aac512))
- allow claude[bot] PRs to be reviewed ([18c9049](https://github.com/ExaDev/claude-code-action/commit/18c9049b4173825e3626e896d8a6a00b32df6c02))
- always create PR instead of pushing directly to main ([6cde541](https://github.com/ExaDev/claude-code-action/commit/6cde54179aa4359c40c8bee2607a4c977baa5042))
- clone target repo directly instead of using git remote ([f150bdc](https://github.com/ExaDev/claude-code-action/commit/f150bdc2598bebd39081b296b58489ca8aeb35ba))
- correct pr_number override gaps and triage prompt placeholder syntax ([af53260](https://github.com/ExaDev/claude-code-action/commit/af53260e325728cb2290a4b146c20f15858107eb))
- correct this repository's own dogfooding interactive trigger ([7c264c0](https://github.com/ExaDev/claude-code-action/commit/7c264c02283d36110cec2ebd34085e0999ac4496))
- **prompts:** add concrete gh pr edit example for description updates ([6a979ef](https://github.com/ExaDev/claude-code-action/commit/6a979ef6288411b80fa71c57638777997c92a6fa))
- **prompts:** avoid redundant PR description updates ([f4f05ac](https://github.com/ExaDev/claude-code-action/commit/f4f05acd25df235fe5dc6f14c7d9b6ccf895da93))
- **prompts:** clarify PR description update instruction ([ea53c9e](https://github.com/ExaDev/claude-code-action/commit/ea53c9ecd3af1df6c8f5b6830bcf8036b6cc2c57))
- **prompts:** instruct bot to comment on PR when errors block execution ([ae02f0f](https://github.com/ExaDev/claude-code-action/commit/ae02f0f2a90f9b821c0e4037901ab27e7b603afd))
- **prompts:** remove label management and add PR title checking ([0969afc](https://github.com/ExaDev/claude-code-action/commit/0969afc1ff30aad7d22448754772009f92d71e20))
- **prompts:** require API verification before flagging hallucinated APIs ([0278704](https://github.com/ExaDev/claude-code-action/commit/0278704f41bae57e84a3d8485ee2301304ebaf55))
- **prompts:** require re-verification of prior technical claims during cleanup ([7d6a60a](https://github.com/ExaDev/claude-code-action/commit/7d6a60ab0d6bdbc416537d829360395fbddabb9b))
- **prompts:** use dynamic bot identity for comment filtering ([e1e7802](https://github.com/ExaDev/claude-code-action/commit/e1e780293196b31f504426ebcced25af0bf3deec))
- **prompts:** use static BOT_NAME instead of GraphQL identity query ([7b3eb30](https://github.com/ExaDev/claude-code-action/commit/7b3eb30ee885fa88118c1f0b45bb97388895dff0))
- push directly to URL instead of using git remote ([9b8a38c](https://github.com/ExaDev/claude-code-action/commit/9b8a38cd79eb6cb6787587de77bc7b044eefcd5a))
- remove duplicate display_report input and pass-through ([09567a4](https://github.com/ExaDev/claude-code-action/commit/09567a41b5e129af728646769de0f1778c6b19e1))
- remove unnecessary Bash(date:*) from allowedTools ([208c0e4](https://github.com/ExaDev/claude-code-action/commit/208c0e450952300a81aea8d87c88e5bec4ad4bbe))
- resolve empty mapping value lint error in upstream-sync workflow ([c188114](https://github.com/ExaDev/claude-code-action/commit/c188114a828c99549a8d98477b3ecf0a103f69a8))
- restore mode's implicit default and claude_args as a full override ([309a4ae](https://github.com/ExaDev/claude-code-action/commit/309a4aec7e3522b635d87e62203470fc2a296157))
- run the Dependabot review job from a trusted base-ref checkout ([657fe90](https://github.com/ExaDev/claude-code-action/commit/657fe9008672b066e79747f7cba97006c7ec23c3))
- simplify token handling to use client token directly ([5f36efe](https://github.com/ExaDev/claude-code-action/commit/5f36efeb51a604538b29f6da4d8504528050e0e4))
- **sync:** add workflows write permission ([309e4c2](https://github.com/ExaDev/claude-code-action/commit/309e4c29c6df4e94329e15b416c443d3d818a59d))
- **sync:** correct remote reference in PR creation step ([658a0ae](https://github.com/ExaDev/claude-code-action/commit/658a0ae64e3feefd09977fefd0470f02343252d6))
- **sync:** improve workflow security and prevent loops ([00db966](https://github.com/ExaDev/claude-code-action/commit/00db966e86e76bb28e3460d593515d9717ccc9e6))
- **sync:** push source/main directly to handle divergence ([aa83a73](https://github.com/ExaDev/claude-code-action/commit/aa83a7332a225863471c59b6126c0f794951048f))
- **sync:** simplify PR creation using gh API ([a852eb4](https://github.com/ExaDev/claude-code-action/commit/a852eb487b02ad257c3b174368e27d91cb331b14))
- **sync:** use conditional token generation to avoid multi-line output issue ([6f96571](https://github.com/ExaDev/claude-code-action/commit/6f96571fb8a1c9487b999ad860559cd73c58e65f))
- **sync:** use dynamic token selection for bidirectional support ([1720dfe](https://github.com/ExaDev/claude-code-action/commit/1720dfe58ad0485e18ef6fbd17ac1f8740be46c9))
- **sync:** use gh api for PR creation to enable auto-merge ([fbab103](https://github.com/ExaDev/claude-code-action/commit/fbab10355b0ef5bd9e0c7b6f3c23c4c2bdd6197f))
- **sync:** use GITHUB_TOKEN for source repo access ([f8aaf24](https://github.com/ExaDev/claude-code-action/commit/f8aaf24cc6842c5a46e77ef6e9e129a25f1cd2e6))
- **sync:** use organization mode for GitHub App token retrieval ([65186e6](https://github.com/ExaDev/claude-code-action/commit/65186e6d325a4e314b7f5ae9899a5e2f6016130a))
- **sync:** use remote fetch instead of worktree for cross-repo sync ([bd0a7c5](https://github.com/ExaDev/claude-code-action/commit/bd0a7c5ac0e607e6cfff34cb1d03f19fa370e863))
- **sync:** use target org's GitHub App credentials for bidirectional sync ([91888d0](https://github.com/ExaDev/claude-code-action/commit/91888d0c0fa845ba40765113165524b4092b50fa))
- **triage:** wire up triage_label and update_issue_body variables ([e09400a](https://github.com/ExaDev/claude-code-action/commit/e09400a4a79360ea2fdcd30f55b7b15ddb2162de))
- **upstream-sync:** allow shell utilities in Claude Code allowed tools ([e2609c8](https://github.com/ExaDev/claude-code-action/commit/e2609c81ecbb4a51fb27bf584d8030ceb44e4412))
- **upstream-sync:** improve upstream reference section in PR template ([15756fe](https://github.com/ExaDev/claude-code-action/commit/15756fe068cc77c99d054869edd1e914af99a87d))
- **upstream-sync:** specify release.json field names in prompt ([ed46f8d](https://github.com/ExaDev/claude-code-action/commit/ed46f8d0bb5f670454fc5a20d8d83a61a92fb417))
- use GraphQL viewer query instead of REST API ([09a5d59](https://github.com/ExaDev/claude-code-action/commit/09a5d599d2c7491314a0db657784ecadcaef9726))
- use unique directory name for target repo clone ([dd2a4eb](https://github.com/ExaDev/claude-code-action/commit/dd2a4ebd87edd3bb3be4b582137dc949e28b0c13))
- **workflow:** grant permissions for reusable workflow ([8e46213](https://github.com/ExaDev/claude-code-action/commit/8e46213021cfb51feb28fb0dc4b3978990c79107))
- **workflow:** handle empty directories and error responses in download script ([3d8affc](https://github.com/ExaDev/claude-code-action/commit/3d8affcaeca882e0e97fd69a355e5f4a40144646))
- **workflow:** pass APP_ID and APP_PRIVATE_KEY secrets to reusable workflow ([006713f](https://github.com/ExaDev/claude-code-action/commit/006713f9ac26a480d170353d12a02204d57914e7))
- **workflows:** convert space-separated tools to comma-separated ([da5b290](https://github.com/ExaDev/claude-code-action/commit/da5b290e39dff4cfc67910b124c3dcab3c4fc319))
- **workflow:** scope App token to claude-code-action repo ([90bdc7f](https://github.com/ExaDev/claude-code-action/commit/90bdc7f393f3b1700e5673b12f06039a717aec5f))
- **workflows:** correct mode check from code-review to review ([f9c4524](https://github.com/ExaDev/claude-code-action/commit/f9c4524f2b620c862885d1be780f8810ef83ade9))
- **workflow:** try ACTIONS_RUNTIME_TOKEN for cross-repo API access ([45250c6](https://github.com/ExaDev/claude-code-action/commit/45250c66ff6fa2eba6afb6829a223f65d5c3f759))
- **workflow:** use GitHub API instead of checkout for shared prompts ([24a9bff](https://github.com/ExaDev/claude-code-action/commit/24a9bff39177036220cf23f3c3b0580423980700))
- **workflow:** use secrets: inherit for reusable workflow ([9fa6914](https://github.com/ExaDev/claude-code-action/commit/9fa691493df9027b10e0bbded1be15187a68b124))

### chore

- remove sync tooling superseded by direct consolidation ([17025ea](https://github.com/ExaDev/claude-code-action/commit/17025ea6a4a728d89a90dccf2eb476bdf61c372e))

### Features

- **action:** add upstream v1.0 pass-through inputs ([a9971cb](https://github.com/ExaDev/claude-code-action/commit/a9971cb44441659b1d4a8a073c5fcb3d43eb76a3))
- **action:** pass BOT_NAME to prompt templates via envsubst ([7e4acf4](https://github.com/ExaDev/claude-code-action/commit/7e4acf41f4638df919913a8fa35c55f0619a48a2))
- add bidirectional sync workflow ([7a55864](https://github.com/ExaDev/claude-code-action/commit/7a5586445e0f8333c8efc13506918806f0382699))
- add release automation and Turborepo task caching ([ba42065](https://github.com/ExaDev/claude-code-action/commit/ba42065892e664b7ba00e0bb0f708c0cb0fb3d49))
- add reusable workflows, Dependabot investigate-and-adapt pipeline, and updated examples ([a73864c](https://github.com/ExaDev/claude-code-action/commit/a73864c1e0748326368ef0a70629806435de04f3))
- add scheduled upstream sync workflow ([529c2e2](https://github.com/ExaDev/claude-code-action/commit/529c2e209e48e0eca969935ea5394c109ebc8f10))
- bring action.yml to full feature parity with the sophisticated lineage ([26d2e03](https://github.com/ExaDev/claude-code-action/commit/26d2e038b40933066293efeb0ceea8cb30aa5ad4))
- fall through to a backup credential when Claude Code fails to run ([7d2c669](https://github.com/ExaDev/claude-code-action/commit/7d2c66904f3215de9fc72de84c375d3b0193ac01))
- list all feedback to avoid duplicating others' comments ([982bc87](https://github.com/ExaDev/claude-code-action/commit/982bc87b155ac3b45eba9ee17a7744e20e95d1f8))
- pass a second credential to this repository's own dogfooding runs ([2ece7a6](https://github.com/ExaDev/claude-code-action/commit/2ece7a63083dc71d731bb2b6382ed3f8766364bd))
- **prompts:** add conduct guidelines for interactive mode ([8c361ee](https://github.com/ExaDev/claude-code-action/commit/8c361ee9273f75063960616e8d008e010b52c475))
- **prompts:** add interactive mode placeholder ([964817e](https://github.com/ExaDev/claude-code-action/commit/964817e5f8fec819c4cec11a77ef20aa21270039))
- **prompts:** add issue-linking guidance to PR description updates ([e93b1b6](https://github.com/ExaDev/claude-code-action/commit/e93b1b68505f204a094a78361ad554e8c40715cd))
- **prompts:** add red flags checklist for code review ([a1741bd](https://github.com/ExaDev/claude-code-action/commit/a1741bd02fc8295e7040b5e5fe3f95892035e2d0))
- **prompts:** add review mode instructions ([47b39c8](https://github.com/ExaDev/claude-code-action/commit/47b39c8a9f8aee5da66dce3845508172351c156a))
- **prompts:** add self-improvement prompt for review mode ([c59bf88](https://github.com/ExaDev/claude-code-action/commit/c59bf887bdd5a0ca3c87939db9f05298e4e30b0c))
- **prompts:** add shared prompts for all modes ([d36aee8](https://github.com/ExaDev/claude-code-action/commit/d36aee801997e0a1a7e2d162f59f82a8d94959c7))
- **prompts:** enhance review command with security checks ([52a768e](https://github.com/ExaDev/claude-code-action/commit/52a768eb87f1b7b694982778081b58e53803e8bc))
- **sync:** enable auto-merge on sync PRs ([9158a73](https://github.com/ExaDev/claude-code-action/commit/9158a73a04c91fd261870932843297270d8f3772))
- **sync:** include CLI changelog in upstream sync context ([8d2670c](https://github.com/ExaDev/claude-code-action/commit/8d2670ceee9c77d734028f69107f574b9c4d3651))
- **sync:** use rebase merge method for linear history ([fe2cff9](https://github.com/ExaDev/claude-code-action/commit/fe2cff930e1e47b4f6af5c32c1ad17ed84a99112))
- **triage:** add API discovery prompt ([c0c0b25](https://github.com/ExaDev/claude-code-action/commit/c0c0b2557156517796ef296d88ff6c00820c43c3))
- **triage:** add core triage task prompt ([1b3bdf6](https://github.com/ExaDev/claude-code-action/commit/1b3bdf661304223fb35d79f2245af8d847d8d844))
- **triage:** add triage mode to action.yml ([e3a5605](https://github.com/ExaDev/claude-code-action/commit/e3a56050eed04119e14a51ac871b896f462c611e))
- **triage:** add triage quality guidelines prompt ([6663efc](https://github.com/ExaDev/claude-code-action/commit/6663efcdc955e1da47e95116ff7323f0368efaa2))
- **triage:** add triage workflow template ([804f02c](https://github.com/ExaDev/claude-code-action/commit/804f02c95b42623476e08067c2da8d5ed49f62e8))
- **upstream-sync:** extract sync prompt into dedicated prompt file ([3215e45](https://github.com/ExaDev/claude-code-action/commit/3215e452eea1da8adf0c0d30ef1c417ea8f25011))
- **workflow:** add issue/PR creation tools to review mode ([b23f0f3](https://github.com/ExaDev/claude-code-action/commit/b23f0f3961b778801019b0e0b28d55c78b7c043f))
- **workflows:** add interactive and review trigger workflows ([84621e0](https://github.com/ExaDev/claude-code-action/commit/84621e07c1532213528b023e7595d70af788dc21))
- **workflows:** add reusable claude-base workflow ([329a0c4](https://github.com/ExaDev/claude-code-action/commit/329a0c48e5dc998a599682eca0936f622bf19581))
- **workflow:** use GitHub App token for cross-repo access ([96e2786](https://github.com/ExaDev/claude-code-action/commit/96e27861c23910d67e93d4b0f3df2490d48930f2))

### Reverts

- remove workflows permission from workflow file ([4c8b241](https://github.com/ExaDev/claude-code-action/commit/4c8b241e86bda8f85a40cbdf57daaacb8a006bfd))

### BREAKING CHANGES

- for its real production consumers, who still expect
  the simple, upstream-delegating design. client moving onto this
  repository directly is a separate, later migration step.

upstream-sync.yml (a weekly cron that used Claude Code to check for
and adapt to anthropics/claude-code-action releases) is superseded by
the ported Dependabot investigate-and-adapt pipeline, which does the
same job triggered by an actual upstream release rather than a fixed
schedule. It was already broken by the prompts/ directory
restructuring, since it depended on the now-removed
.github/prompts/upstream-sync/01-sync-task.md.

debug-app.yml, minimal-push.yml, test-git-push.yml, test-main-push.yml,
and TEST_SYNC.md were scratch workflows and a test file built while
originally developing bidirectional-sync.yml; dead once it's gone.

docs/plans/2026-02-23-issue-triage-*.md describe the now-superseded
envsubst-based triage architecture in specific technical detail --
kept as-is they would actively mislead a future reader about how
triage mode actually works, not just be dated.
