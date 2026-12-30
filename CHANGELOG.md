## [1.25.3](https://github.com/ExaDev/claude-code-action/compare/v1.25.2...v1.25.3) (2026-12-29)

### Bug Fixes

- **release:** list every releasing commit type in notes ([ed35b20](https://github.com/ExaDev/claude-code-action/commit/ed35b2073e893209e60200f8889fa436c2ca65b9))
- **release:** run the release notes check where packages are installed ([ffa9d37](https://github.com/ExaDev/claude-code-action/commit/ffa9d37ac07e638e7ad53fe833b455ac4988a814))

### Build System

- **deps-dev:** bump @anthropic-ai/claude-code from 2.1.352 to 2.1.354 ([8075fae](https://github.com/ExaDev/claude-code-action/commit/8075fae03f8f8444894ada4c600c71dfe9e9ade5))
- **deps-dev:** bump lint-staged ([e404fe9](https://github.com/ExaDev/claude-code-action/commit/e404fe9f492d7243ceb11b31c114926ed17a981f))

## [1.25.2](https://github.com/ExaDev/claude-code-action/compare/v1.25.1...v1.25.2) (2026-12-28)

### Bug Fixes

- **headroom:** allow a slow runner longer before stopping setup ([7410714](https://github.com/ExaDev/claude-code-action/commit/74107148fef25d0dd137ea5d0c0ce0c157ec7bc6))
- **headroom:** bound the setup commands and retry release-age requests ([1a25b5c](https://github.com/ExaDev/claude-code-action/commit/1a25b5cb695da4a2aa0d910606d440264e6e15e2)), closes [ExaDev/claude-code-action#271](https://github.com/ExaDev/claude-code-action/issues/271) [ExaDev/claude-code-action#268](https://github.com/ExaDev/claude-code-action/issues/268)
- **headroom:** isolate the setup python calls from the checkout ([8bedf3e](https://github.com/ExaDev/claude-code-action/commit/8bedf3e890ca60105216911768c73c147de97953))

## [1.25.1](https://github.com/ExaDev/claude-code-action/compare/v1.25.0...v1.25.1) (2026-12-27)

## [1.25.0](https://github.com/ExaDev/claude-code-action/compare/v1.24.2...v1.25.0) (2026-11-27)

### Bug Fixes

- **review:** record nothing, not a failed job, for an update the ledger refuses ([726a00b](https://github.com/ExaDev/claude-code-action/commit/726a00b303bce7d79d305d61f36ce75fb3230378))

### Features

- **review:** send an update the ledger refuses back for its repair turn ([e7a5803](https://github.com/ExaDev/claude-code-action/commit/e7a58035ff0b43abc72e360522b77aa9d1ed8502))
- **review:** tell the reviewer a finding is never both reported and given a status ([caf10c7](https://github.com/ExaDev/claude-code-action/commit/caf10c78e01a46c13b78242377ec54e3a6047153))

## [1.24.2](https://github.com/ExaDev/claude-code-action/compare/v1.24.1...v1.24.2) (2026-11-13)

## [1.24.1](https://github.com/ExaDev/claude-code-action/compare/v1.24.0...v1.24.1) (2026-11-12)

### Bug Fixes

- **review:** pass the composed prompt to Claude Code as a file ([1e1a04d](https://github.com/ExaDev/claude-code-action/commit/1e1a04d6ffc37c2e3d5483ebe40022725e4af7ea)), closes [#198](https://github.com/ExaDev/claude-code-action/issues/198)

## [1.24.0](https://github.com/ExaDev/claude-code-action/compare/v1.23.0...v1.24.0) (2026-11-11)

### Bug Fixes

- **examples:** fail a dispatched review when the pull request lookup fails ([cca56f0](https://github.com/ExaDev/claude-code-action/commit/cca56f09df846496e2c889c0403d9a4abfad1258))
- **review:** give a dispatched review its base branch and head commit ([20f1b7f](https://github.com/ExaDev/claude-code-action/commit/20f1b7f1d93d7f9ae7c31824fc6bd9d4a55a0c73))

### Features

- **examples:** let the direct review example be dispatched for a pull request ([5489159](https://github.com/ExaDev/claude-code-action/commit/54891597876ba8db1dd305501e0dd0a5c997c483))

## [1.23.0](https://github.com/ExaDev/claude-code-action/compare/v1.22.8...v1.23.0) (2026-11-11)

### Features

- **review:** give an invalid ledger update one structured repair turn ([4cf448f](https://github.com/ExaDev/claude-code-action/commit/4cf448f8c842cc1b6d957562c679e4f3faac0781)), closes [#192](https://github.com/ExaDev/claude-code-action/issues/192)

## [1.22.8](https://github.com/ExaDev/claude-code-action/compare/v1.22.7...v1.22.8) (2026-11-10)

### Bug Fixes

- **headroom:** check the reusable workflows' Headroom defaults against the anchors ([723d365](https://github.com/ExaDev/claude-code-action/commit/723d3652a2160985244f4ea097b5662ce79c30a7))

## [1.22.7](https://github.com/ExaDev/claude-code-action/compare/v1.22.6...v1.22.7) (2026-11-10)

### Bug Fixes

- **dependabot:** name the repository when the Auto-merge job calls gh ([8343cb7](https://github.com/ExaDev/claude-code-action/commit/8343cb7c82ba9f3f79c56df90dc87f9a74143c1f))
- **dependabot:** withdraw auto-merge when a bump is no longer enabled or eligible ([f174514](https://github.com/ExaDev/claude-code-action/commit/f174514fdf80333e739f27fd960f06f4b7a6451d))

## [1.22.6](https://github.com/ExaDev/claude-code-action/compare/v1.22.5...v1.22.6) (2026-11-10)

## [1.22.5](https://github.com/ExaDev/claude-code-action/compare/v1.22.4...v1.22.5) (2026-11-10)

## [1.22.4](https://github.com/ExaDev/claude-code-action/compare/v1.22.3...v1.22.4) (2026-11-10)

## [1.22.3](https://github.com/ExaDev/claude-code-action/compare/v1.22.2...v1.22.3) (2026-11-10)

## [1.22.2](https://github.com/ExaDev/claude-code-action/compare/v1.22.1...v1.22.2) (2026-11-10)

## [1.22.1](https://github.com/ExaDev/claude-code-action/compare/v1.22.0...v1.22.1) (2026-11-10)

## [1.22.0](https://github.com/ExaDev/claude-code-action/compare/v1.21.0...v1.22.0) (2026-11-10)

### Bug Fixes

- **review:** fetch the head's history before the ancestry check in a shallow checkout ([5b02695](https://github.com/ExaDev/claude-code-action/commit/5b0269581b0bc4f29567879fd37263184c1599cb)), closes [#176](https://github.com/ExaDev/claude-code-action/issues/176)

### Features

- **review:** re-review the delta since the last reviewed head with the ledger ([f0dceb2](https://github.com/ExaDev/claude-code-action/commit/f0dceb26c6b7ad7ab1186ac60f103cab84d47cac)), closes [#176](https://github.com/ExaDev/claude-code-action/issues/176)

## [1.21.0](https://github.com/ExaDev/claude-code-action/compare/v1.20.0...v1.21.0) (2026-11-10)

### Bug Fixes

- **review:** name the commit the read step could not fetch from origin ([ce59fca](https://github.com/ExaDev/claude-code-action/commit/ce59fcaa8af12d4ce2e3f46de90622e5204e178f)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)
- **review:** record a class the repository promotes once, as the repository's ([61548b8](https://github.com/ExaDev/claude-code-action/commit/61548b89e805acc494effc86645c665e08c684bd)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)
- **review:** refuse a repository invariants file that lists a class key twice ([9764fba](https://github.com/ExaDev/claude-code-action/commit/9764fba11522c23a40c163dff21105cc48e33217)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)
- **review:** stop telling the reviewer a gone instance stays open if reported again ([a257457](https://github.com/ExaDev/claude-code-action/commit/a257457ddf6cd197ef698d8a4b2fb64d031b07ea)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)

### Features

- **review:** derive invariants and enumerate their instances before reviewing ([4b31893](https://github.com/ExaDev/claude-code-action/commit/4b318931d8e358c6cbecd28945501add8580c6f6)), closes [#175](https://github.com/ExaDev/claude-code-action/issues/175)

## [1.20.0](https://github.com/ExaDev/claude-code-action/compare/v1.19.1...v1.20.0) (2026-11-10)

### Bug Fixes

- **review:** make the ledger unavailable, not the review failed, when GitHub reads fail ([0135173](https://github.com/ExaDev/claude-code-action/commit/0135173cebb78104268e0136cdfbb179e6661846)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)
- **review:** read the ledger update the reviewer wrote anywhere in its own messages ([d0a9936](https://github.com/ExaDev/claude-code-action/commit/d0a99361b60ad36755496ff9701261435bb019ae)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)
- **review:** stop on a ledger comment whose data block cannot be read ([8e1568a](https://github.com/ExaDev/claude-code-action/commit/8e1568a4cc32f97834b1b64197ed4739400b776a)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)
- **review:** write the ledger step summary without a fallback path ([6001b24](https://github.com/ExaDev/claude-code-action/commit/6001b24dc8e96c257e568dd753faeb35120fa5e2))

### Features

- **review:** keep a review ledger of reviewed heads, findings and invariants ([e9742cf](https://github.com/ExaDev/claude-code-action/commit/e9742cfd277e3276d11c90b5e567fc8849a7fa57)), closes [#174](https://github.com/ExaDev/claude-code-action/issues/174)

## [1.19.1](https://github.com/ExaDev/claude-code-action/compare/v1.19.0...v1.19.1) (2026-11-09)

### Bug Fixes

- keep the repository check from looking up its own made-up names ([06dd0fa](https://github.com/ExaDev/claude-code-action/commit/06dd0fa764f71f0ee6e1d8f24c58498fe25825bd))

## [1.19.0](https://github.com/ExaDev/claude-code-action/compare/v1.18.0...v1.19.0) (2026-11-05)

### Bug Fixes

- describe intentional federation proxy bypass ([fe5b695](https://github.com/ExaDev/claude-code-action/commit/fe5b69594daea83bbb32f4eda3e088650a41da68))

### Features

- support federated credential fallback ([f2d5b62](https://github.com/ExaDev/claude-code-action/commit/f2d5b621d70a4216f232780ccacb607416f63d2c))

## [1.18.0](https://github.com/ExaDev/claude-code-action/compare/v1.17.2...v1.18.0) (2026-11-02)

### Features

- **review:** never add or change an issue reference or closing keyword in a PR description ([92329b7](https://github.com/ExaDev/claude-code-action/commit/92329b7be60af55a2ee6e7d24fe0f4e2c2dfc42d))

## [1.17.2](https://github.com/ExaDev/claude-code-action/compare/v1.17.1...v1.17.2) (2026-10-31)

## [1.17.1](https://github.com/ExaDev/claude-code-action/compare/v1.17.0...v1.17.1) (2026-10-29)

## [1.17.0](https://github.com/ExaDev/claude-code-action/compare/v1.16.5...v1.17.0) (2026-10-25)

### Features

- **triage:** merge the triage summary into the issue body in the action, not through the model ([94e2b37](https://github.com/ExaDev/claude-code-action/commit/94e2b37a6becec41422895c53f8091fbdd8b41c3))

## [1.16.5](https://github.com/ExaDev/claude-code-action/compare/v1.16.4...v1.16.5) (2026-10-17)

### Bug Fixes

- pin the fork commit that wires timeout_minutes at the top level ([bfdf5f6](https://github.com/ExaDev/claude-code-action/commit/bfdf5f60eb2462b5f0000adf46d8c18c67415d79))

## [1.16.4](https://github.com/ExaDev/claude-code-action/compare/v1.16.3...v1.16.4) (2026-10-17)

### Bug Fixes

- detect a turn-limit hit from the SDK result subtype ([462bd09](https://github.com/ExaDev/claude-code-action/commit/462bd093b4b1e28f2f4548845b95526ded0d3e0d))
- let an attempt that stopped at its turn limit reach the wrap-up ([67c5d4e](https://github.com/ExaDev/claude-code-action/commit/67c5d4ec344d33fefbb62edad4aca3bb5f4b380d))
- name each way an attempt can finish and still fail the chain ([22a92cb](https://github.com/ExaDev/claude-code-action/commit/22a92cbcf0ba98447d4c98f3182998e207fbbf6e))
- pass the provider and federation inputs to every follow-on call ([15d5470](https://github.com/ExaDev/claude-code-action/commit/15d5470eeb20b35f078e7fea4331eed444ca67b0))
- stop the credential chain for every attempt that ran Claude Code and failed ([285152e](https://github.com/ExaDev/claude-code-action/commit/285152e60c752bc6d5957f748032430419d36876))
- stop the credential chain once an attempt succeeds ([b57866d](https://github.com/ExaDev/claude-code-action/commit/b57866d230abd043dbebaa72a09b6d1d850534f8))

## [1.16.3](https://github.com/ExaDev/claude-code-action/compare/v1.16.2...v1.16.3) (2026-10-05)

### Bug Fixes

- keep eslint out of the turbo cache directory ([26b3e95](https://github.com/ExaDev/claude-code-action/commit/26b3e955bc94a52a545665e0bfbaf28ee2bb7287))

## [1.16.2](https://github.com/ExaDev/claude-code-action/compare/v1.16.1...v1.16.2) (2026-10-01)

### Bug Fixes

- **dogfood:** review stacked pull requests again after a base retarget ([5397825](https://github.com/ExaDev/claude-code-action/commit/5397825c34edb0ba1248d556055bd3974a3e03d6)), closes [#112](https://github.com/ExaDev/claude-code-action/issues/112)

## [1.16.1](https://github.com/ExaDev/claude-code-action/compare/v1.16.0...v1.16.1) (2026-09-30)

### Bug Fixes

- review stacked pull requests again after their base is retargeted ([c8c99ea](https://github.com/ExaDev/claude-code-action/commit/c8c99ea398b0c83a6163e3b3775704b1b187eb66)), closes [#110](https://github.com/ExaDev/claude-code-action/issues/110)

## [1.16.0](https://github.com/ExaDev/claude-code-action/compare/v1.15.2...v1.16.0) (2026-09-27)

### Bug Fixes

- temporarily pin every Claude Code invocation to ExaDev/claude-code-action-fork ([b738e8f](https://github.com/ExaDev/claude-code-action/commit/b738e8f0f8af9faab4ea6972dc1d80dc5dbeedb4)), closes [#1863](https://github.com/ExaDev/claude-code-action/issues/1863)

### Features

- add timeout_minutes passthrough input ([bfa35cc](https://github.com/ExaDev/claude-code-action/commit/bfa35cc48c24328a64b5f3b8d4ebb52e8cdf8cee))

## [1.15.2](https://github.com/ExaDev/claude-code-action/compare/v1.15.1...v1.15.2) (2026-09-26)

## [1.15.1](https://github.com/ExaDev/claude-code-action/compare/v1.15.0...v1.15.1) (2026-09-26)

## [1.15.0](https://github.com/ExaDev/claude-code-action/compare/v1.14.0...v1.15.0) (2026-09-20)

### Bug Fixes

- **examples:** pass the generic demo's model output through the environment ([8d4543b](https://github.com/ExaDev/claude-code-action/commit/8d4543ba76b1d57eb436fb278f662f2b039f055a))
- **generic:** never resume a session, post a progress comment, or wrap up in generic mode ([796110f](https://github.com/ExaDev/claude-code-action/commit/796110f73c53e189bd7ed0de4507559d3230b276))

### Features

- expose the final result text as a result output ([9966a44](https://github.com/ExaDev/claude-code-action/commit/9966a44a8fa57f07b703c928bae7906df8dce772))

## [1.14.0](https://github.com/ExaDev/claude-code-action/compare/v1.13.0...v1.14.0) (2026-09-20)

### Bug Fixes

- **examples:** allow only the intended events in the triage job condition ([2d9ecf3](https://github.com/ExaDev/claude-code-action/commit/2d9ecf380ffc510792d7f77e79ad32c796245a38))

### Features

- **examples:** let the triage examples and this repository's own triage run on demand ([19ba4e6](https://github.com/ExaDev/claude-code-action/commit/19ba4e62c38ccfd36b68c510247cf4c8dd333d84))
- **triage:** accept an issue number so a caller can dispatch triage by hand ([877857f](https://github.com/ExaDev/claude-code-action/commit/877857f35757a713f1a4be8dd56b78b84f679b9d))

## [1.13.0](https://github.com/ExaDev/claude-code-action/compare/v1.12.5...v1.13.0) (2026-09-20)

### Bug Fixes

- **triage:** fall back to issue types seen on existing issues when the organisation lookup fails ([6664e60](https://github.com/ExaDev/claude-code-action/commit/6664e60b05e0644927f71273fc772f814c2cdb03))
- **triage:** pass comment and body text inline and sub-issue ids as integers ([89082cc](https://github.com/ExaDev/claude-code-action/commit/89082cc78429a56cd7d0af69cb2650b70e764972))

### Features

- list the allowed and denied tools in the composed prompt ([841735d](https://github.com/ExaDev/claude-code-action/commit/841735d2bdc65f4384d2dc9c23e76b050bd19849))
- report how many tool calls the runner rejected in each run ([063125f](https://github.com/ExaDev/claude-code-action/commit/063125f93eeefd7fe29c936f091b5a1ea4785ff8))
- **review:** tell the reviewer how its shell commands are checked ([edc7119](https://github.com/ExaDev/claude-code-action/commit/edc711988d123d038b1b45488fbde8345a7bed54))
- **triage:** confine writes to the triggering issue apart from relationship links ([7ac486f](https://github.com/ExaDev/claude-code-action/commit/7ac486fa404f700abe87984e232868185e8952c3))
- **triage:** give the exact call for recording a native blocked-by relationship ([7df860d](https://github.com/ExaDev/claude-code-action/commit/7df860d5b086163309888cbd63a7987f54852d2e))

## [1.12.5](https://github.com/ExaDev/claude-code-action/compare/v1.12.4...v1.12.5) (2026-09-20)

### Bug Fixes

- **ci:** serialise this repository's own triage runs per issue ([61da4bc](https://github.com/ExaDev/claude-code-action/commit/61da4bc01997d7785ac49962243e2521646f1541))
- **examples:** make the triage examples able to re-triage, serialise per issue and name allowed bots ([2df7028](https://github.com/ExaDev/claude-code-action/commit/2df70281cba4ac2ccd3565186957b8fe5529cec8))

## [1.12.4](https://github.com/ExaDev/claude-code-action/compare/v1.12.3...v1.12.4) (2026-09-20)

## [1.12.3](https://github.com/ExaDev/claude-code-action/compare/v1.12.2...v1.12.3) (2026-09-20)

### Bug Fixes

- **action:** redact secret-shaped text from a failed attempt's diagnosis ([579a2f9](https://github.com/ExaDev/claude-code-action/commit/579a2f930cee898e9e2d778192eed89989e44986))
- **action:** report why an attempt failed and read the rate-limit gate from the real result message ([2af4ed5](https://github.com/ExaDev/claude-code-action/commit/2af4ed513e36084d177bc0533ac002ead5ed428b))

## [1.12.2](https://github.com/ExaDev/claude-code-action/compare/v1.12.1...v1.12.2) (2026-09-17)

### Bug Fixes

- **review:** surface the head commit so a resumed session can't mistake a re-review for a repeat ([7be0d16](https://github.com/ExaDev/claude-code-action/commit/7be0d168d27d4042811cd63a8e6d07c76a70231c))

## [1.12.1](https://github.com/ExaDev/claude-code-action/compare/v1.12.0...v1.12.1) (2026-09-14)

### Bug Fixes

- convert semantic-release plugin scripts to TypeScript ([7517e8f](https://github.com/ExaDev/claude-code-action/commit/7517e8f691e11b786d155182c76e2a8d46dd7995))
- cover .mts files in the pre-commit lint-staged glob ([f96490b](https://github.com/ExaDev/claude-code-action/commit/f96490b5a4c4649b4abecf0a776fa9017fd4bdcf))

## [1.12.0](https://github.com/ExaDev/claude-code-action/compare/v1.11.0...v1.12.0) (2026-09-11)

### Bug Fixes

- **action:** define COMMENT_ID before referencing it in the progress-comment step ([b0cf863](https://github.com/ExaDev/claude-code-action/commit/b0cf863c1856a7b39538c0fba46725dc80a4ec47))

### Features

- **action:** retry the same credential once on a genuine short-lived rate limit ([8c4cc0d](https://github.com/ExaDev/claude-code-action/commit/8c4cc0d2b77128f11527b52bdec77fd11e32b51d))
- **review:** let review mode convert a pull request to draft when it is genuinely unfinished ([0c98155](https://github.com/ExaDev/claude-code-action/commit/0c981553295d5ba491e317de2eb7ba974c06c0a3))

## [1.11.0](https://github.com/ExaDev/claude-code-action/compare/v1.10.2...v1.11.0) (2026-09-11)

### Features

- escalate unposted findings to issues and record wrap-up failures in the step summary ([0ac5d8b](https://github.com/ExaDev/claude-code-action/commit/0ac5d8b4b3b98c803fd554503b71dde61c9dd96d))

## [1.10.2](https://github.com/ExaDev/claude-code-action/compare/v1.10.1...v1.10.2) (2026-09-10)

### Bug Fixes

- **examples:** grant id-token: write in the direct-form triage example ([9206a9f](https://github.com/ExaDev/claude-code-action/commit/9206a9f5076571885a319807cba450a30add1f43))
- **triage:** count real comments across pages and exclude Headroom's own comment ([059ce1f](https://github.com/ExaDev/claude-code-action/commit/059ce1fe0f78211385a18a9f8f32cdb3f166e97c))
- **triage:** filter counted comments by this run's own actor identity ([797416f](https://github.com/ExaDev/claude-code-action/commit/797416fd1a84ca2632c0bb12420017df1ef01ee8))
- **triage:** use claude[bot] as the expected identity when github_token is empty ([4193cf8](https://github.com/ExaDev/claude-code-action/commit/4193cf8952f21368e5b0600d8d9ad7c39b5b7968))
- **triage:** verify a comment or body marker landed before calling a run successful ([9fce79f](https://github.com/ExaDev/claude-code-action/commit/9fce79ff6e532ca5f20cebc281c421479aa3f69c))
- **triage:** verify against a run-start timestamp, not the progress comment's id ([08d13ab](https://github.com/ExaDev/claude-code-action/commit/08d13abc81a20fbc34fefda27c0bca9299627b8f))

## [1.10.1](https://github.com/ExaDev/claude-code-action/compare/v1.10.0...v1.10.1) (2026-09-10)

### Bug Fixes

- **action:** fail loudly when the OIDC workflow-file check silently skips a run ([707da62](https://github.com/ExaDev/claude-code-action/commit/707da629ecc43a99178b1baba42b9e46e99af8aa))

## [1.10.0](https://github.com/ExaDev/claude-code-action/compare/v1.9.1...v1.10.0) (2026-09-10)

### Bug Fixes

- **headroom:** stop the proxy after every call site that can still need it ([f468205](https://github.com/ExaDev/claude-code-action/commit/f4682052707e76a134a8afcdbde6997d9b6aa421))
- **headroom:** use the newest, not oldest, PyPI file upload time for the age gate ([a69a98e](https://github.com/ExaDev/claude-code-action/commit/a69a98eaec657ecffe1df4776a86d9eecd218a11))

### Features

- **headroom:** enable context compression by default ([1f2f942](https://github.com/ExaDev/claude-code-action/commit/1f2f9426c950dc2a593c17a1698e6cac0c5a401a))

## [1.9.1](https://github.com/ExaDev/claude-code-action/compare/v1.9.0...v1.9.1) (2026-09-10)

### Bug Fixes

- **headroom:** render savings as a markdown table instead of a dense sentence ([8909c38](https://github.com/ExaDev/claude-code-action/commit/8909c38508249b3eab2a43a2e112a3cea5ab13d1))

## [1.9.0](https://github.com/ExaDev/claude-code-action/compare/v1.8.2...v1.9.0) (2026-09-10)

### Features

- **headroom:** report an aggregate token-volume-weighted compression percentage ([22c74f3](https://github.com/ExaDev/claude-code-action/commit/22c74f35c6840d4b4f30b8e618a8a4183a62426d))

## [1.8.2](https://github.com/ExaDev/claude-code-action/compare/v1.8.1...v1.8.2) (2026-09-10)

## [1.8.1](https://github.com/ExaDev/claude-code-action/compare/v1.8.0...v1.8.1) (2026-09-10)

## [1.8.0](https://github.com/ExaDev/claude-code-action/compare/v1.7.0...v1.8.0) (2026-09-10)

### Bug Fixes

- **headroom:** discover the docker registry's real token realm ([1985964](https://github.com/ExaDev/claude-code-action/commit/198596462baffa8ee75329ac9edb578f60a171ba))

### Features

- **headroom:** enforce the same 7-day minimum release age for docker ([6137170](https://github.com/ExaDev/claude-code-action/commit/6137170969fdbadd56cfc542e6fb60c0148a3934))

## [1.7.0](https://github.com/ExaDev/claude-code-action/compare/v1.6.0...v1.7.0) (2026-09-10)

### Bug Fixes

- **headroom:** parse PyPI's Z-suffixed timestamp on Python <3.11 ([779bea1](https://github.com/ExaDev/claude-code-action/commit/779bea1311708d81ec2b39e7ecdf660c3bfae505))

### Features

- **headroom:** enforce a 7-day minimum release age for the pip install ([ecf823a](https://github.com/ExaDev/claude-code-action/commit/ecf823ab7d4a1be6f379607bc7e884556cd2888d))

## [1.6.0](https://github.com/ExaDev/claude-code-action/compare/v1.5.0...v1.6.0) (2026-09-10)

### Bug Fixes

- **headroom:** escalate to SIGKILL when stopping the pip-installed proxy ([d76ee9a](https://github.com/ExaDev/claude-code-action/commit/d76ee9a110cbbc7fd6a27432104513d3f09ae652))

### Features

- **headroom:** default to pip instead of Docker, with a toggle ([f0d7489](https://github.com/ExaDev/claude-code-action/commit/f0d748957b5e55d50d48b01ed0314e138ee07396))

## [1.5.0](https://github.com/ExaDev/claude-code-action/compare/v1.4.1...v1.5.0) (2026-09-09)

### Bug Fixes

- **headroom:** dedupe the savings comment and document field provenance ([74b7066](https://github.com/ExaDev/claude-code-action/commit/74b706608eb123e9f43e1ce5fbcc6af123f90442))

### Features

- **headroom:** add headroom_show_savings to post stats on the PR ([16de71e](https://github.com/ExaDev/claude-code-action/commit/16de71e47896062db77e39d69abd046beb728339))
- **headroom:** surface token savings on the run, not just as an output ([e6490c5](https://github.com/ExaDev/claude-code-action/commit/e6490c5c7ff78edd73030245792eab5d5afe9d0d))

## [1.4.1](https://github.com/ExaDev/claude-code-action/compare/v1.4.0...v1.4.1) (2026-09-09)

## [1.4.0](https://github.com/ExaDev/claude-code-action/compare/v1.3.0...v1.4.0) (2026-09-09)

### Bug Fixes

- unblock the headroom smoke test's own OIDC and comment permissions ([a51faf6](https://github.com/ExaDev/claude-code-action/commit/a51faf641d7506ad4fa59783418bbf38af8744e6))
- use a single redirect block in the headroom smoke test summary ([be37c3f](https://github.com/ExaDev/claude-code-action/commit/be37c3f25e80dca35e662632a4e13d72d710784c))

### Features

- **headroom:** run a local Headroom proxy in front of the Anthropic API ([ff34be7](https://github.com/ExaDev/claude-code-action/commit/ff34be77faf16914fd0552759c41aadc77a281f3))

## [1.3.0](https://github.com/ExaDev/claude-code-action/compare/v1.2.0...v1.3.0) (2026-09-09)

### Features

- **examples:** gate review on whether the event changed anything ([582b52d](https://github.com/ExaDev/claude-code-action/commit/582b52d8a8dd32161c69f6a469f4bf3b4434dbfb))

## [1.2.0](https://github.com/ExaDev/claude-code-action/compare/v1.1.3...v1.2.0) (2026-09-04)

### Bug Fixes

- **generic:** pass github_token in the direct example to skip OIDC App-token minting ([593f86b](https://github.com/ExaDev/claude-code-action/commit/593f86b19f8298d7b91787b29f54a397f6baab80))

### Features

- **generic:** add direct-call example for generic mode ([7c1011a](https://github.com/ExaDev/claude-code-action/commit/7c1011ad0c1ee162b544db47eff88271704e576d))
- **generic:** add generic mode with prompt_file input ([bfba01a](https://github.com/ExaDev/claude-code-action/commit/bfba01af5fb8f29da4ba2090c59843ab1c55e81d))

## [1.1.3](https://github.com/ExaDev/claude-code-action/compare/v1.1.2...v1.1.3) (2026-09-04)

### Bug Fixes

- delete the progress comment once real output exists, dedupe reposts ([a8f3934](https://github.com/ExaDev/claude-code-action/commit/a8f3934d60f7284b236d4081d78168e9d95744a2))
- never adopt an existing progress comment, only ever delete stale ones ([c8b2ed6](https://github.com/ExaDev/claude-code-action/commit/c8b2ed6b2e10789a600d1a213d2eb5d5b13e7a23))
- only reuse a terminal-failed progress comment, never a pending one ([0786f2c](https://github.com/ExaDev/claude-code-action/commit/0786f2c3e853e95982e1fee29c5c100a423dd63c))

## [1.1.2](https://github.com/ExaDev/claude-code-action/compare/v1.1.1...v1.1.2) (2026-09-04)

### Bug Fixes

- correct the Node version needed for unflagged type stripping ([75c8453](https://github.com/ExaDev/claude-code-action/commit/75c845352b1dd6374a17be33f29d575bb703a420))
- raise engines.node floor to match lint-staged's own requirement ([8cb749b](https://github.com/ExaDev/claude-code-action/commit/8cb749b1d374a785df4eebffed71efab92a4e50e))

### Reverts

- Revert "chore: give CI jobs headroom for a slower npm ci under Node 24" ([7acbcc9](https://github.com/ExaDev/claude-code-action/commit/7acbcc9decb59bde217e787a8c8ca7a97d9bfa9e))
- Revert "chore: raise Node baseline to >=23.6" ([4c77bc1](https://github.com/ExaDev/claude-code-action/commit/4c77bc173b45d71d3a505eb8ea3466656f5f4c28))

## [1.1.1](https://github.com/ExaDev/claude-code-action/compare/v1.1.0...v1.1.1) (2026-09-03)

### Bug Fixes

- **interactive:** check the right actor per event, restore allowed_bots ([bb05a01](https://github.com/ExaDev/claude-code-action/commit/bb05a014388818396ad564029565d95f38b0b863))
- **interactive:** correct a false safety claim about the deny list ([1e06038](https://github.com/ExaDev/claude-code-action/commit/1e06038ba97cefcad73c236067afdcca7c1e77f1))
- **interactive:** grant bare Bash instead of an enumerated allowlist ([8a6cfb4](https://github.com/ExaDev/claude-code-action/commit/8a6cfb4653671b2f112d55d212ba6da3890aace1))
- **interactive:** skip bot-authored events before the trigger check ([99aac34](https://github.com/ExaDev/claude-code-action/commit/99aac34525ecd528b571fce76a92721b8039089d))

## [1.1.0](https://github.com/ExaDev/claude-code-action/compare/v1.0.0...v1.1.0) (2026-09-03)

### Bug Fixes

- **lint:** exclude the generated CHANGELOG.md from markdown lint ([60bed44](https://github.com/ExaDev/claude-code-action/commit/60bed44f0e181374abb0927c8cdc976ff9f55ef5))
- **prompts:** exclude gh api from what counts as an issue-creation tool ([d7bf2fc](https://github.com/ExaDev/claude-code-action/commit/d7bf2fc8b87011afe2b473c1d4411f7f8a05f7f4))
- **prompts:** make the out-of-scope issue-filing instruction mode-aware ([fd14157](https://github.com/ExaDev/claude-code-action/commit/fd14157d00241da7309d70b03e0f5188bdc17606))

### Features

- **prompts:** add a closing-keyword pass to the title/description fix ([bf33fdd](https://github.com/ExaDev/claude-code-action/commit/bf33fddc5eb5d7932dc0877c633521bbf8760fff))
- **prompts:** add a Conduct section to interactive mode ([4290117](https://github.com/ExaDev/claude-code-action/commit/4290117c635117a0ad0c753de2ae6911b925942f))
- **prompts:** restore hallucinated-API and Streisand-artefact review checks ([bbffa0b](https://github.com/ExaDev/claude-code-action/commit/bbffa0b454a17f1fcea0316080e6a5989f11db31))

## 1.0.0 (2026-09-03)

### Bug Fixes

- **action:** allow gh api graphql commands in review mode ([b9af7e3](https://github.com/ExaDev/claude-code-action/commit/b9af7e3b2399c5a4b6beb66851062717233253ee))
- **action:** use Claude App token by default for claude[bot] identity ([564d582](https://github.com/ExaDev/claude-code-action/commit/564d58289b67b0a3162a34654db69a6cd2010e62))
- add the missing format-changelog semantic-release plugin ([e53913a](https://github.com/ExaDev/claude-code-action/commit/e53913a3b1ca8f992a98e20eef18cdefb4844c2c))
- address review feedback on upstream-sync workflow ([2c46087](https://github.com/ExaDev/claude-code-action/commit/2c4608772874a552354352103f9cf8afc085934e))
- allow claude[bot] PRs to be reviewed ([8a152e5](https://github.com/ExaDev/claude-code-action/commit/8a152e5c751b273e1033b8e690ee222ddcbdb984))
- always create PR instead of pushing directly to main ([b97cbe3](https://github.com/ExaDev/claude-code-action/commit/b97cbe3bec27bfe604459a0f5cbdc44a9feb4314))
- clone target repo directly instead of using git remote ([3e55aaf](https://github.com/ExaDev/claude-code-action/commit/3e55aaf52a1f5a2c6f701df9743b53defd667881))
- correct pr_number override gaps and triage prompt placeholder syntax ([617d3a6](https://github.com/ExaDev/claude-code-action/commit/617d3a6ebdf8f87578488cdc97c3903d1fb42039))
- correct this repository's own dogfooding interactive trigger ([66252a1](https://github.com/ExaDev/claude-code-action/commit/66252a14f57b75281a3e33893c7b2250e384a775))
- **prompts:** add concrete gh pr edit example for description updates ([412b31c](https://github.com/ExaDev/claude-code-action/commit/412b31cf8f13e81c4011865b9f2c089d583e5d56))
- **prompts:** avoid redundant PR description updates ([646fd3a](https://github.com/ExaDev/claude-code-action/commit/646fd3a06eb07c56e69645a4208174142062be50))
- **prompts:** clarify PR description update instruction ([dc6f1fd](https://github.com/ExaDev/claude-code-action/commit/dc6f1fd0d045bf8be50428db8073f7ee881a6abd))
- **prompts:** instruct bot to comment on PR when errors block execution ([5ae2fd8](https://github.com/ExaDev/claude-code-action/commit/5ae2fd88bc0c44cb8480e5df8eb92e4065680d15))
- **prompts:** remove label management and add PR title checking ([8d53039](https://github.com/ExaDev/claude-code-action/commit/8d5303922e3129de04298e1f0cc0c057322eefc5))
- **prompts:** require API verification before flagging hallucinated APIs ([ac750d1](https://github.com/ExaDev/claude-code-action/commit/ac750d1266bd6f2190fd41fa0bb3532c84ab2beb))
- **prompts:** require re-verification of prior technical claims during cleanup ([09512c5](https://github.com/ExaDev/claude-code-action/commit/09512c5f3e57610bfabf39fe606d9ca22acf22f3))
- **prompts:** use dynamic bot identity for comment filtering ([1d91d5f](https://github.com/ExaDev/claude-code-action/commit/1d91d5fbdc3ea789751841b7fce5582b31ceec16))
- **prompts:** use static BOT_NAME instead of GraphQL identity query ([2d48eb4](https://github.com/ExaDev/claude-code-action/commit/2d48eb43402ceb8494b0d8b531871b5ec0d94195))
- push directly to URL instead of using git remote ([bf88347](https://github.com/ExaDev/claude-code-action/commit/bf8834753680f2a88b78d1077d2aba1d36e2e5f0))
- remove duplicate display_report input and pass-through ([9171e98](https://github.com/ExaDev/claude-code-action/commit/9171e985e02c8c49b2f99c8219bc15053800ac72))
- remove unnecessary Bash(date:*) from allowedTools ([f4c011c](https://github.com/ExaDev/claude-code-action/commit/f4c011cf65eec47e4c96b835c61e08e32afa3239))
- resolve empty mapping value lint error in upstream-sync workflow ([a9afb3d](https://github.com/ExaDev/claude-code-action/commit/a9afb3d79247e7b58d5d0c09067928fc2615ce92))
- restore mode's implicit default and claude_args as a full override ([8a44e92](https://github.com/ExaDev/claude-code-action/commit/8a44e92c16ae463fe7d97c3684ee734845de4ff9))
- run the Dependabot review job from a trusted base-ref checkout ([9699aa1](https://github.com/ExaDev/claude-code-action/commit/9699aa1ea2f400bcb5d6d3df44d340c2311bdba6))
- simplify token handling to use client token directly ([0af149c](https://github.com/ExaDev/claude-code-action/commit/0af149c23df71d2754e2c920c72007563f443e0a))
- **sync:** add workflows write permission ([1f28ca2](https://github.com/ExaDev/claude-code-action/commit/1f28ca204bf09a4a3b2f149e2a975c4fcf302c4f))
- **sync:** correct remote reference in PR creation step ([2af2aa3](https://github.com/ExaDev/claude-code-action/commit/2af2aa30f9383c03edb11b62e3b8af17124fe442))
- **sync:** improve workflow security and prevent loops ([c70de68](https://github.com/ExaDev/claude-code-action/commit/c70de68a8091ac00c7c7158c87ea3f756b707c32))
- **sync:** push source/main directly to handle divergence ([909ad23](https://github.com/ExaDev/claude-code-action/commit/909ad238f6acff37f2d91eda3c118720c3ae1249))
- **sync:** simplify PR creation using gh API ([e46605e](https://github.com/ExaDev/claude-code-action/commit/e46605e5fb604d1ce7409026d6ae217eaaaa635d))
- **sync:** use conditional token generation to avoid multi-line output issue ([f7d2578](https://github.com/ExaDev/claude-code-action/commit/f7d2578d4682235181783be31f45f38f570356fa))
- **sync:** use dynamic token selection for bidirectional support ([e1a2dd4](https://github.com/ExaDev/claude-code-action/commit/e1a2dd4b4e56fbd13f291fa77ad5666bcf346285))
- **sync:** use gh api for PR creation to enable auto-merge ([58f80fe](https://github.com/ExaDev/claude-code-action/commit/58f80fe4a648d9e0cdb224fe71044943634b5d8c))
- **sync:** use GITHUB_TOKEN for source repo access ([a5d19be](https://github.com/ExaDev/claude-code-action/commit/a5d19bee136684b71cab64df5337a79baa901966))
- **sync:** use organization mode for GitHub App token retrieval ([8b128c0](https://github.com/ExaDev/claude-code-action/commit/8b128c0ed84b1048053cbafd08904f4fd1bd96e1))
- **sync:** use remote fetch instead of worktree for cross-repo sync ([f5f367d](https://github.com/ExaDev/claude-code-action/commit/f5f367d3af5eda7a438e74fecff613aff8d246c9))
- **sync:** use target org's GitHub App credentials for bidirectional sync ([1184a2f](https://github.com/ExaDev/claude-code-action/commit/1184a2f582883cc25934b63d1f5c6aed62adbe97))
- **triage:** wire up triage_label and update_issue_body variables ([55fe4a5](https://github.com/ExaDev/claude-code-action/commit/55fe4a5c1352f2bc6bf41ece41fb48c2d1e82de9))
- **upstream-sync:** allow shell utilities in Claude Code allowed tools ([b78a507](https://github.com/ExaDev/claude-code-action/commit/b78a507797ea64e5998c4cfe715a041a6be7a6db))
- **upstream-sync:** improve upstream reference section in PR template ([24ca556](https://github.com/ExaDev/claude-code-action/commit/24ca55649036f2617e65f38f4fb910604a32fb8c))
- **upstream-sync:** specify release.json field names in prompt ([5703c06](https://github.com/ExaDev/claude-code-action/commit/5703c0681d6deead8a3a8bf3853ff1097fb041df))
- use GraphQL viewer query instead of REST API ([6e88ed1](https://github.com/ExaDev/claude-code-action/commit/6e88ed143fd535bc4f903583cfee32b19d1403ca))
- use unique directory name for target repo clone ([4aaf0b2](https://github.com/ExaDev/claude-code-action/commit/4aaf0b25fdbc0ea5ef0d73924a33a3dd723c14e0))
- **workflow:** grant permissions for reusable workflow ([8da3516](https://github.com/ExaDev/claude-code-action/commit/8da35169d75df6ac00f96d37ea93459aab4c493a))
- **workflow:** handle empty directories and error responses in download script ([5f0eb84](https://github.com/ExaDev/claude-code-action/commit/5f0eb84ed80d21a8e00b8afc21844f68f1946bd3))
- **workflow:** pass APP_ID and APP_PRIVATE_KEY secrets to reusable workflow ([8d9925a](https://github.com/ExaDev/claude-code-action/commit/8d9925adb16dbed799e14f2217aaa9aaf428d72e))
- **workflows:** convert space-separated tools to comma-separated ([6be0e74](https://github.com/ExaDev/claude-code-action/commit/6be0e74f72da876ee842d312e8d2648d557ebbd4))
- **workflow:** scope App token to claude-code-action repo ([0d7fc1e](https://github.com/ExaDev/claude-code-action/commit/0d7fc1eef47f945b48f12a8bf9da61dbf3e04cf9))
- **workflows:** correct mode check from code-review to review ([fdfbb2f](https://github.com/ExaDev/claude-code-action/commit/fdfbb2f9e3669cefa1d6e7ed91aca6cdd8c072cf))
- **workflow:** try ACTIONS_RUNTIME_TOKEN for cross-repo API access ([312f7c6](https://github.com/ExaDev/claude-code-action/commit/312f7c6bc774ebbc658f0e35d95d465b5f0af9ee))
- **workflow:** use GitHub API instead of checkout for shared prompts ([be824e0](https://github.com/ExaDev/claude-code-action/commit/be824e0510b02cfea78ce4db1a0d58bf84c43156))
- **workflow:** use secrets: inherit for reusable workflow ([4944c64](https://github.com/ExaDev/claude-code-action/commit/4944c646fd3bf2cc67c700a2fa3b18e5ff6ebff9))

### chore

- remove sync tooling superseded by direct consolidation ([1af4e54](https://github.com/ExaDev/claude-code-action/commit/1af4e54790626ad49f3d6ce6dbd0ef6bcc2e0df9))

### Features

- **action:** add upstream v1.0 pass-through inputs ([2a8a599](https://github.com/ExaDev/claude-code-action/commit/2a8a5992ab2a1530d11392e491bc830e30fbfe23))
- **action:** pass BOT_NAME to prompt templates via envsubst ([6957736](https://github.com/ExaDev/claude-code-action/commit/69577368fabee8fe73ce545e91d92b0dd7db38ad))
- add bidirectional sync workflow ([0b6bd16](https://github.com/ExaDev/claude-code-action/commit/0b6bd1635f01a33e02200993180030aedc660387))
- add release automation and Turborepo task caching ([ccf8d40](https://github.com/ExaDev/claude-code-action/commit/ccf8d40b65f405ec58d351d21f4e834fb0fde4a3))
- add reusable workflows, Dependabot investigate-and-adapt pipeline, and updated examples ([641557d](https://github.com/ExaDev/claude-code-action/commit/641557d8aa027ae4a76076c4d2e5593f63f8b2f7))
- add scheduled upstream sync workflow ([40ea31c](https://github.com/ExaDev/claude-code-action/commit/40ea31cf020f9fb37e2205f40bb5ff21ab4969b6))
- bring action.yml to full feature parity with the sophisticated lineage ([60373e7](https://github.com/ExaDev/claude-code-action/commit/60373e7a996e6629f58cc1a20e88bd89d39abdcd))
- fall through to a backup credential when Claude Code fails to run ([a652c77](https://github.com/ExaDev/claude-code-action/commit/a652c77d2191b3d9b1c842b8f7c721062fb62f3f))
- list all feedback to avoid duplicating others' comments ([714ea36](https://github.com/ExaDev/claude-code-action/commit/714ea367ca6c1dc654c4c6a11f88d04105f5bdc2))
- pass a second credential to this repository's own dogfooding runs ([448dadc](https://github.com/ExaDev/claude-code-action/commit/448dadceb4a05f8dfeaaf90eb1ac21443f4e6c2d))
- **prompts:** add conduct guidelines for interactive mode ([98e8f9c](https://github.com/ExaDev/claude-code-action/commit/98e8f9ce5527de8a7c169e81239c9755f1ef09ce))
- **prompts:** add interactive mode placeholder ([964817e](https://github.com/ExaDev/claude-code-action/commit/964817e5f8fec819c4cec11a77ef20aa21270039))
- **prompts:** add issue-linking guidance to PR description updates ([6573506](https://github.com/ExaDev/claude-code-action/commit/6573506ec38efd29a1d0158f4b295945127e8eef))
- **prompts:** add red flags checklist for code review ([02a9384](https://github.com/ExaDev/claude-code-action/commit/02a9384162f4d87444274f0f1159f145f768d50f))
- **prompts:** add review mode instructions ([47b39c8](https://github.com/ExaDev/claude-code-action/commit/47b39c8a9f8aee5da66dce3845508172351c156a))
- **prompts:** add self-improvement prompt for review mode ([e205957](https://github.com/ExaDev/claude-code-action/commit/e205957012e18a28c413bc2d9949ad454573e07c))
- **prompts:** add shared prompts for all modes ([d36aee8](https://github.com/ExaDev/claude-code-action/commit/d36aee801997e0a1a7e2d162f59f82a8d94959c7))
- **prompts:** enhance review command with security checks ([9ef6855](https://github.com/ExaDev/claude-code-action/commit/9ef68558893060e4a1c328b65a5c8b87c8475de6))
- **sync:** enable auto-merge on sync PRs ([4684465](https://github.com/ExaDev/claude-code-action/commit/4684465d4781ee829353b500ad4e909dc720ec3c))
- **sync:** include CLI changelog in upstream sync context ([2c845bf](https://github.com/ExaDev/claude-code-action/commit/2c845bf34be96ce33646c147adcf40e46bc2d2ae))
- **sync:** use rebase merge method for linear history ([b86708c](https://github.com/ExaDev/claude-code-action/commit/b86708c08458d01689b71e793f7d812a6ee5d095))
- **triage:** add API discovery prompt ([ae37f68](https://github.com/ExaDev/claude-code-action/commit/ae37f6897ffddea91e9f26fe98eb25a817645ce5))
- **triage:** add core triage task prompt ([b5660cb](https://github.com/ExaDev/claude-code-action/commit/b5660cbd98ca390739333106279a5b8eaec24781))
- **triage:** add triage mode to action.yml ([58ce3db](https://github.com/ExaDev/claude-code-action/commit/58ce3db4a5e895b0d6eee892b18ee8290566a862))
- **triage:** add triage quality guidelines prompt ([14ce468](https://github.com/ExaDev/claude-code-action/commit/14ce468251e5f08f11ff3f015019b7fed45d16ec))
- **triage:** add triage workflow template ([a615319](https://github.com/ExaDev/claude-code-action/commit/a6153199ef823ecb2dfbaad5bcd247de6ecde3e6))
- **upstream-sync:** extract sync prompt into dedicated prompt file ([e2f3fdb](https://github.com/ExaDev/claude-code-action/commit/e2f3fdbdf202893d16caf5372fb7bf14d414e172))
- **workflow:** add issue/PR creation tools to review mode ([2cc9087](https://github.com/ExaDev/claude-code-action/commit/2cc9087bf65dcff155caf5fd21a541d475ca2843))
- **workflows:** add interactive and review trigger workflows ([3206009](https://github.com/ExaDev/claude-code-action/commit/3206009144ba0ee3e3bb2a3ff3cde6a70b1f5165))
- **workflows:** add reusable claude-base workflow ([8fe394a](https://github.com/ExaDev/claude-code-action/commit/8fe394a988faea8028d9d5e9363d0dd99d60d6b8))
- **workflow:** use GitHub App token for cross-repo access ([a1b4fa6](https://github.com/ExaDev/claude-code-action/commit/a1b4fa631ccb7a9f658f331819d0d75a30cceba2))

### Reverts

- remove workflows permission from workflow file ([6e32906](https://github.com/ExaDev/claude-code-action/commit/6e32906624bb960f4cb9d76521de11672d76ea21))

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
