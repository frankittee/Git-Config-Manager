# Repository Guidelines

This repository contains `g`, a Rust CLI that stores Git identity profiles and applies them to repository-local or global Git configuration.

## Ground Rules

- Never touch the developer's real profiles. Profiles default to `$HOME/.config/git-config-manager/config.toml`; tests and manual experiments must set `G_CONFIG_DIR` to a temporary directory and run Git in temporary repositories.
- Wrap every Rust, hk, and GitHub CLI command with `mise x --` (for example `mise x -- mbx test`, `mise x -- gh auth status`). `mbx` is the cargo wrapper installed by mise; CI calls it directly.
- Never edit `Cargo.lock` by hand except for an intentional package-version change.
- Avoid new dependencies and abstractions for small features.
- Keep `skills/g/SKILL.md` and `README.md` in sync with CLI behavior.
- Do not record the demo unless the user explicitly asks.

## Project Structure

| Path | Purpose |
| --- | --- |
| `src/main.rs` | Parses commands and coordinates profile and Git operations. |
| `src/cli.rs` | Defines the `usage-rs` command-line interface and shell completions. |
| `src/profiles.rs` | Validates and atomically persists profiles; resolves `G_CONFIG_DIR`. |
| `src/git.rs` | Reads and updates Git configuration and parses `~/.ssh/config`. |
| `src/doctor.rs` | Checks profiles against the environment and reports errors and warnings. |
| `src/tui.rs` | The ratatui interface shown when `g` runs with no arguments. |
| `src/prompt.rs` | Interactive `add` and `edit` prompts built on [demand](https://github.com/jdx/demand); validators and alias suggestions are pure and unit-tested. |
| `src/input.rs` | Line-based prompts used when no terminal is available. |
| `tests/cli.rs` | End-to-end CLI tests in isolated temporary directories and Git repositories. |
| `skills/g/SKILL.md` | Agent skill documenting safe `g` usage. |
| `install.sh` | POSIX installer that downloads release binaries. |
| `demo/demo.tape` | VHS script that records `demo/demo.gif` for the README. |
| `.github/workflows/ci.yml` | Runs fmt, Clippy, and tests on Linux and macOS. |
| `.github/workflows/release.yml` | On `v*` tags, builds Linux musl (x86_64, aarch64) and macOS aarch64 binaries, signs a Packslip manifest, and publishes the GitHub release. |
| `hk.pkl`, `cliff.toml`, `scripts/release.sh` | Git hooks, git-cliff changelog config, and the release script. |

## Development Commands

```sh
mise install                                        # Install the toolchain once
mise x -- hk install --mise                         # Install Git hooks once
mise x -- mbx build                                 # Debug build
mise x -- mbx run -- add work                       # Run the CLI locally
mise x -- mbx test                                  # Unit and integration tests
mise x -- mbx fmt                                   # Format
mise x -- mbx clippy --all-targets -- -D warnings   # Lint
mise x -- mbx build --release --locked              # Locked release build
mise run check                                      # fmt --check + Clippy via hk
mise run fix                                        # Apply fmt and Clippy fixes via hk
```

Before finishing a change, run fmt, Clippy, and tests; all three must pass.

hk hooks enforce: `commit-msg` requires Conventional Commits, `pre-commit` formats staged Rust files, and `pre-push` runs `mbx fmt --check` and Clippy.

## Coding Style

- Use standard `rustfmt` output with four-space indentation.
- Use `snake_case` for modules, functions, variables, and tests; use `PascalCase` for structs and enums.
- Keep functions small, behavior explicit, and error messages actionable.
- Use `anyhow::Context` at I/O and process boundaries.
- In Markdown, keep each paragraph and list item on one line; break lines only where Markdown structure or code requires it.

## Testing

- Put focused unit tests beside their module under `#[cfg(test)]`; put observable CLI behavior in `tests/cli.rs`.
- Name tests after behavior, for example `duplicate_suggests_edit`.
- Use `tempfile` for isolation and invoke Git through `std::process::Command`.
- Cover success paths, validation failures, non-terminal input, signing transitions, and rollback-sensitive changes.

## Commits and Pull Requests

- Use Conventional Commit subjects matching history, for example `feat: add profile import` or `fix: preserve signing config`. The type drives the version bump: `fix` is a patch, `feat` a minor, and a breaking change (`!`) a major release.
- Keep commits scoped and do not mix unrelated refactors with feature or bug-fix work.
- Update `CHANGELOG.md` for user-visible changes.
- Pull requests explain the behavior change, motivation, CLI examples, and validation performed, and link relevant issues. Include screenshots only when terminal presentation changed.
- Squash-merge pull requests by default. Keep version bumps in a separate release commit.

## Demo Recording

Only when the user asks, regenerate `demo/demo.gif` with `mise run demo` after user-visible CLI or TUI changes. It needs `ttyd` on `PATH` (for example `brew install ttyd`); mise fetches `vhs` and `ffmpeg`. The tape uses a throwaway `HOME` with a fake `~/.ssh/config` (`github-personal`, `github-work`), its own `G_CONFIG_DIR`, and `/tmp/my-project`, so it never reveals real profiles or SSH hosts. Keep its waits for prompts and the TUI to render before typing: keystrokes sent before raw mode is enabled are echoed by the shell.

## Releases

Releases are triggered only by pushing a `v*` tag.

1. Run `mise run release` (or `mise run release 1.2.3` for an explicit version) on a clean tree. It computes the version with git-cliff, runs fmt, Clippy, and tests, updates `Cargo.toml`, `Cargo.lock`, and `CHANGELOG.md`, commits `chore(version): vX.Y.Z`, and creates an annotated tag.
2. Confirm the tag matches the `Cargo.toml` version; the release workflow fails otherwise.
3. Push with `git push --follow-tags`.

The script only prepends a new section to `CHANGELOG.md`. Never rewrite older entries.
