# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [v2.2.1](https://github.com/frankittee/Git-Config-Manager/compare/v2.2.0..v2.2.1) - 2026-12-05

#### Continuous Integration
- Declare Packslip artifacts, glibc_min, and resources (#1) - ([8af5cf5](https://github.com/frankittee/Git-Config-Manager/commit/8af5cf55607f137981a3e55041bb8b18940a62b4)) - frankittee

## [v2.2.0](https://github.com/frankittee/Git-Config-Manager/compare/v2.1.0..v2.2.0) - 2026-12-02

#### Features
- Add GNU Linux release builds - ([1261d3a](https://github.com/frankittee/Git-Config-Manager/commit/1261d3a501a31ebe126fd6c38c3658e2aa1bfcca)) - frankittee

#### Documentation
- Refresh usage and contributor guides - ([18e7bfc](https://github.com/frankittee/Git-Config-Manager/commit/18e7bfcaa993b771cde137bd1b6e0012b124b21b)) - frankittee

## [v2.1.0](https://github.com/frankittee/Git-Config-Manager/compare/v2.0.0..v2.1.0) - 2026-12-01

#### Features
- Sign release manifest with Packslip - ([1a1305a](https://github.com/frankittee/Git-Config-Manager/commit/1a1305aaf138bd174dd00a51178cd3fca50d6f43)) - frankittee

## [v2.0.0](https://github.com/frankittee/Git-Config-Manager/compare/v1.5.0..v2.0.0) - 2026-11-23

#### Bug Fixes
- [**breaking**] Rename the default profile directory - ([80378e7](https://github.com/frankittee/Git-Config-Manager/commit/80378e77895c78ea0e5f4727bb221d1888537490)) - frankittee

## [v1.5.0](https://github.com/frankittee/Git-Config-Manager/compare/v1.4.0..v1.5.0) - 2026-11-23

#### Features
- Complete saved profiles for g use - ([fa0d38c](https://github.com/frankittee/Git-Config-Manager/commit/fa0d38c2bfabe1a963273b591eeecadef69e446d)) - frankittee

#### Bug Fixes
- Restore Git settings after profile use - ([be70780](https://github.com/frankittee/Git-Config-Manager/commit/be70780e13ebeffccdd6b82286c4f89e17ef1265)) - frankittee

#### Refactoring
- Simplify Git config helpers - ([cdfb243](https://github.com/frankittee/Git-Config-Manager/commit/cdfb2431c516f5b48ebd5449af4e7353cc482fdd)) - frankittee

#### Documentation
- Clarify profile completion trigger - ([9954efe](https://github.com/frankittee/Git-Config-Manager/commit/9954efe5de53f9a00ee7baa972da247d07090f62)) - frankittee

## [v1.4.0](https://github.com/frankittee/Git-Config-Manager/compare/v1.3.0..v1.4.0) - 2026-11-18

#### Features
- Configure repository SSH authentication keys - ([c41672c](https://github.com/frankittee/Git-Config-Manager/commit/c41672cb27485908f5735bd581f6fdb7a1fd6f9b)) - frankittee

#### Bug Fixes
- Restore remote URLs and simplify profile prompts - ([1f93188](https://github.com/frankittee/Git-Config-Manager/commit/1f9318879c3d992fbda9a4d5d22cdd89b6fc23b3)) - frankittee

## [v1.3.0](https://github.com/frankittee/Git-Config-Manager/compare/v1.2.0..v1.3.0) - 2026-11-16

#### Features
- Detect gpg.format from signing key - ([34773d5](https://github.com/frankittee/Git-Config-Manager/commit/34773d58fb91ac984322b0a87838b82588bb0df3)) - frankittee
- Add info --short and doctor - ([a85c37b](https://github.com/frankittee/Git-Config-Manager/commit/a85c37bd1048f6b3ab1f0c2d8eefd64c674011ae)) - frankittee

#### Miscellaneous Chores
- Run Rust commands through mbx - ([a0641ad](https://github.com/frankittee/Git-Config-Manager/commit/a0641ad92acd9a83fe507bbe41fde0a224f72c37)) - frankittee

#### Continuous Integration
- Drop x86_64 macOS release builds - ([6c2c91c](https://github.com/frankittee/Git-Config-Manager/commit/6c2c91c7e7a5910dafcbb41b25f88b41a8207d02)) - frankittee

## [v1.2.0](https://github.com/frankittee/Git-Config-Manager/compare/v1.1.0..v1.2.0) - 2026-11-11

#### Features
- Use demand for interactive add and edit prompts - ([e5d2ec5](https://github.com/frankittee/Git-Config-Manager/commit/e5d2ec5a4b96eb1b42d3546362b36abb5cf85922)) - frankittee

## [v1.1.0](https://github.com/frankittee/Git-Config-Manager/compare/v1.0.0..v1.1.0) - 2026-11-11

#### Features
- Add inline form for interactive add and edit - ([3eabd7a](https://github.com/frankittee/Git-Config-Manager/commit/3eabd7a19ec7b786f28f247a68f0e86ff4dd9876)) - frankittee

#### Bug Fixes
- Clarify g use success message - ([2e7b48d](https://github.com/frankittee/Git-Config-Manager/commit/2e7b48d887d69729527f6bcde1613e0c456b9433)) - frankittee

#### Documentation
- Add VHS demo recording - ([7636110](https://github.com/frankittee/Git-Config-Manager/commit/7636110df0b0e0c07d1706e0cb9cc14cfb27346c)) - frankittee

## [v1.0.0](https://github.com/frankittee/Git-Config-Manager/compare/v0.6.0..v1.0.0) - 2026-11-11

#### Features
- Add -C, unuse, import/export, shell completion and agent skill - ([f81a332](https://github.com/frankittee/Git-Config-Manager/commit/f81a332e57e4607a745bac2f27f40f6b9274b3e9)) - frankittee

#### Documentation
- Add custom readme title - ([bb6e5c1](https://github.com/frankittee/Git-Config-Manager/commit/bb6e5c11ca14e6f8ef6ca780f914f197c7b0ab39)) - frankittee

#### Build System
- Replace prek and cog with hk and git-cliff - ([3b5294d](https://github.com/frankittee/Git-Config-Manager/commit/3b5294dcec3f7ff0d7b98547c82f634b5b2cc635)) - frankittee
- Drop cargo-edit from release script - ([90f3896](https://github.com/frankittee/Git-Config-Manager/commit/90f3896aca7f4adc037cc848a34419c744390c72)) - frankittee

#### Continuous Integration
- Run fmt, clippy and tests on push and pull requests - ([91316e6](https://github.com/frankittee/Git-Config-Manager/commit/91316e6976a1149f836d7e68df8f4fe8ccdb5734)) - frankittee

## [v0.6.0](https://github.com/frankittee/Git-Config-Manager/compare/81965f560517eec28d5f5468a3bdd9412db587ac..v0.6.0) - 2026-09-03
#### Features
- migrate CLI to usage-rs - ([f534c91](https://github.com/frankittee/Git-Config-Manager/commit/f534c916443c53fb6e2da4e7c04f6695c35bafd4)) - frankittee
#### Documentation
- update repository links - ([041809e](https://github.com/frankittee/Git-Config-Manager/commit/041809edf746a0b4d6dcbb0522fc1db2f546a791)) - frankittee
#### Miscellaneous Chores
- remove local GitHub token - ([81965f5](https://github.com/frankittee/Git-Config-Manager/commit/81965f560517eec28d5f5468a3bdd9412db587ac)) - frankittee

- - -


## [0.5.0] - 2026-08-15

### Changed

- Renamed the command-line executable to `g`.

## [0.4.4] - 2026-08-14

### Fixed

- SSH signing profiles now set `gpg.format=ssh` when applied.

## [0.4.3] - 2026-08-03

### Fixed

- Profile updates now preserve a symlinked `config.toml` and atomically update its target file.

## [0.4.2] - 2026-08-01

### Fixed

- The SSH host alias picker now fits its visible entries and shows an accurate scrollbar when more aliases are available.

## [0.4.1] - 2026-08-01

### Fixed

- SSH host alias discovery now uses `ssh2-config-rs` to follow nested `Include` directives, including relative paths, `~`, and glob patterns.

## [0.4.0] - 2026-07-31

### Added

- Profiles can now store an optional SSH host alias. Applying one rewrites all SSH remote fetch and explicit push URLs after validating a literal matching `Host` entry in `~/.ssh/config`.

## [0.3.0] - 2026-07-30

### Added

- Added a Ratatui terminal interface for browsing, creating, editing, deleting, and applying profiles, with responsive layouts and contextual status information. Run `g` without a subcommand to open it.
- Added an installer for verified Linux and macOS release binaries.

## [0.2.0] - 2026-07-30

### Changed

- `g use` now applies a profile to the global Git configuration when run directly from the user's home directory and reports the written configuration file after success.
- Renamed `g current` to `g info`.

## [0.1.1] - 2026-07-30

### Fixed

- Replaced the platform-dependent `file` output check with an ELF `INTERP` segment check for static Linux musl binaries.
- Fixed the x86_64 Linux musl release job.

## [0.1.0] - 2026-07-30

### Added

- Added interactive Git identity profile creation and editing.
- Added profile listing, inspection, removal, application, and current-profile detection.
- Added optional Git commit signing configuration.
- Added atomic profile storage at `$HOME/.config/git-config-switch/config.toml`.
- Added transactional repository-local Git configuration updates with rollback.
- Added tagged GitHub releases for Linux x86_64/ARM64 musl and macOS Intel/Apple Silicon.

[Unreleased]: https://github.com/frankittee/Git-Config-Manager/compare/v0.5.0...HEAD
[0.5.0]: https://github.com/frankittee/Git-Config-Manager/compare/v0.4.4...v0.5.0
[0.4.4]: https://github.com/frankittee/Git-Config-Manager/compare/v0.4.3...v0.4.4
[0.4.3]: https://github.com/frankittee/Git-Config-Manager/compare/v0.4.2...v0.4.3
[0.4.2]: https://github.com/frankittee/Git-Config-Manager/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/frankittee/Git-Config-Manager/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/frankittee/Git-Config-Manager/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/frankittee/Git-Config-Manager/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/frankittee/Git-Config-Manager/compare/v0.1.1...v0.2.0
[0.1.1]: https://github.com/frankittee/Git-Config-Manager/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/frankittee/Git-Config-Manager/releases/tag/v0.1.0
