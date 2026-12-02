<div align="center">

<img src="assets/readme-title.svg" alt="Git-Config-Manager" width="560">

**Switch Git identities without leaving your terminal.**

A fast, focused CLI for managing Git profiles per repository.

[![Release](https://img.shields.io/github/v/release/frankittee/Git-Config-Manager?style=flat-square)](https://github.com/frankittee/Git-Config-Manager/releases/latest)
[![CI](https://img.shields.io/github/actions/workflow/status/frankittee/Git-Config-Manager/ci.yml?style=flat-square&label=ci)](https://github.com/frankittee/Git-Config-Manager/actions/workflows/ci.yml)
[![Release build](https://img.shields.io/github/actions/workflow/status/frankittee/Git-Config-Manager/release.yml?style=flat-square&label=release)](https://github.com/frankittee/Git-Config-Manager/actions/workflows/release.yml)
![License](https://img.shields.io/badge/license-MIT-blue?style=flat-square)
[![Rust](https://img.shields.io/badge/built%20with-Rust-dea584?style=flat-square)](https://www.rust-lang.org/)

</div>

`g` keeps your work, personal, and open-source Git identities apart. Save each identity once as a profile, then apply its name, email, signing key, and SSH settings to a repository with one command.

```text
$ g use work
Applied 'work' to .git/config
```

![g demo](demo/demo.gif)

## Features

- **Repository-first.** `g use` writes to the current repository's `.git/config`, so one project's identity never leaks into another.
- **Commit signing.** Switches `user.signingkey`, `commit.gpgsign`, and `gpg.format` together, for both OpenPGP and SSH keys.
- **Multiple GitHub accounts.** Rewrites SSH remotes through a `Host` alias from `~/.ssh/config`, or pins a per-repository SSH authentication key.
- **Reversible.** `g unuse` restores the configuration that existed before `g` touched it.
- **Safe writes.** Validates before writing and rolls back if any Git configuration write fails.
- **Terminal UI and scripts.** Run `g` for an interactive UI, or pass every field as a flag in automation.

## Contents

- [Install](#install)
- [Quick start](#quick-start)
- [Guides](#guides): [commit signing](#commit-signing), [multiple GitHub accounts](#multiple-github-accounts), [removing an identity](#removing-an-identity), [sharing profiles](#sharing-profiles)
- [Terminal UI](#terminal-ui)
- [Command reference](#command-reference)
- [Shell completion](#shell-completion)
- [How it works](#how-it-works)
- [AI agents](#ai-agents)
- [Development](#development)

## Install

`g` runs on Linux (x86_64, ARM64) and macOS (Apple Silicon).

**Install script.** Downloads the latest release, verifies its SHA-256 checksum, installs `g` to `~/.local/bin`, and prints the [shell completion](#shell-completion) setup:

```sh
curl --proto '=https' --tlsv1.2 -LsSf \
  https://raw.githubusercontent.com/frankittee/Git-Config-Manager/main/install.sh | sh
```

Set `G_INSTALL_DIR` to choose another directory or `G_VERSION` to pin a release:

```sh
curl --proto '=https' --tlsv1.2 -LsSf \
  https://raw.githubusercontent.com/frankittee/Git-Config-Manager/main/install.sh | \
  G_INSTALL_DIR="$HOME/bin" G_VERSION="2.1.0" sh
```

**Packslip.** Releases from v2.1.0 onward include a signed [Packslip](https://packslip.dev/docs/install/) manifest. Packslip verifies the release signature and the archive before installing:

```sh
packslip install github.com/frankittee/Git-Config-Manager
```

**mise.** The [Packslip backend](https://packslip.dev/docs/mise/) verifies and installs `g` without a separate Packslip CLI. Omit `-g` to add it to the current project's `mise.toml` instead:

```sh
mise use -g packslip:github.com/frankittee/Git-Config-Manager
```

**From source.** Requires a stable Rust toolchain:

```sh
cargo install --git https://github.com/frankittee/Git-Config-Manager
```

Intel Macs have no prebuilt binaries after v1.2.0. Install from source, or use `G_VERSION=1.2.0` with the install script.

## Quick start

Create a profile. In a terminal, `g add` asks for each field with inline prompts:

```text
$ g add work
Git author name Ada Lovelace
Git author email ada@company.example
Signing key ~/.ssh/id_ed25519.pub
SSH host alias
Leave blank to skip · tab completes: github-personal, github-work
> github-w
 → github-work
✓ Saved profile `work`
```

Only name and email are required; leave the other fields blank to skip them. In the prompts, `enter` submits a field, `tab` completes an SSH host alias from `~/.ssh/config`, `↑`/`↓` move through suggestions, `ctrl+u` clears the field, and `esc` or `ctrl+c` cancels.

Apply the profile inside a repository and check the result:

```sh
cd my-project
g use work
g info      # shows which saved profile matches this repository
g doctor    # checks every profile for missing keys and SSH aliases
```

Change a profile later with `g edit work`, which shows the same prompts prefilled with the current values.

## Guides

### Commit signing

Give a profile a signing key and `g use` sets `user.signingkey`, enables `commit.gpgsign`, and picks `gpg.format`: `openpgp` for hex key IDs or fingerprints such as `ABC123DE`, and `ssh` for anything else, such as `~/.ssh/id_ed25519.pub`.

```sh
g edit work --signing-key ~/.ssh/id_ed25519.pub
g edit work --no-signing    # remove the key and disable signing
```

You can also paste an OpenSSH public key directly. `g use` stores it as an inline `user.signingkey`, and Git signs with the matching private key from `ssh-agent`. So that `git log --show-signature` can verify SSH signatures, `g use` adds the profile email and key to `.git/ssh/g-allowed-signers` and points `gpg.ssh.allowedSignersFile` at it. An allowed signers file you configured yourself takes precedence.

Applying a profile without a signing key removes the signing settings from the target configuration.

### Multiple GitHub accounts

There are two independent ways to make Git use the right SSH account for a repository. You can use either or both.

**SSH host alias.** Declare one `Host` alias per account in `~/.ssh/config`:

```text
Host github-work
  HostName github.com
  IdentityFile ~/.ssh/github-work
```

Then set it on the profile:

```sh
g edit work --ssh-host github-work
g use work
```

`g use` checks that the alias exists (including files pulled in by `Include`), then rewrites the SSH fetch URLs and explicit push URLs of every remote, for example `git@github.com:owner/repo.git` becomes `git@github-work:owner/repo.git`. HTTPS and local URLs are left alone.

**SSH authentication key.** Pin a public key to the profile, with the matching private key loaded in `ssh-agent` and the public key added to the GitHub account:

```sh
ssh-add ~/.ssh/github-work
g edit work --ssh-auth-key ~/.ssh/github-work.pub
g use work
```

`g use` copies the key to `.git/ssh/g-auth.pub` and sets the repository's `core.sshCommand` to offer it. Without an SSH host alias, OpenSSH skips your SSH configuration and offers only this key. With an alias, OpenSSH loads its normal configuration so the alias resolves; keep that alias's `IdentityFile` entries limited to the same account. `--ssh-auth-key` accepts a `.pub` path (relative paths resolve from the current directory, `~/` is expanded) or the full key line in quotes. Profiles with an SSH authentication key can only be applied to a repository, not to the global configuration.

Remove either setting with `g edit work --no-ssh-host` or `g edit work --no-ssh-auth-key`.

### Removing an identity

```sh
g unuse
```

Before applying the first profile, `g use` saves the existing identity, signing, SSH command, and remote URL values in a `[g]` section of the same Git configuration. `g unuse` restores them, removes keys that were originally absent, deletes the managed `.git/ssh/g-auth.pub`, and clears the backup. `.git/ssh/g-allowed-signers` is kept so earlier signatures still verify the next time a profile is applied. It leaves alone any setting `g` did not apply and any remote URL you edited by hand since the last rewrite. When nothing is applied, it exits successfully with a message.

Repositories whose remotes were rewritten by a version of `g` that predates URL backups may need a one-time manual fix if the original URL is already gone.

### Sharing profiles

`g export` prints a profile as TOML. `g import` reads one from a file or from standard input (omit the file or pass `-`), validates it, and refuses to overwrite an existing profile unless you pass `--force`.

```sh
g export work > work.toml
g import work-copy work.toml
g export work | g import work2
```

Exported files contain your email address and signing key, so keep them private.

## Terminal UI

Run `g` with no subcommand to browse, apply, and edit profiles interactively.

| Key | Action |
| --- | --- |
| `↑` / `↓`, `j` / `k` | Move between profiles |
| `Enter`, `u` | Apply the selected profile |
| `a` | Add a profile |
| `e` | Edit the selected profile |
| `d` | Delete the selected profile (asks for confirmation) |
| `q` | Quit |

In the add and edit form, `Tab` moves between fields, `Space` toggles commit signing, `Enter` saves, and `Esc` cancels. All optional fields accept an empty value.

## Command reference

| Command | Description |
| --- | --- |
| `g` | Open the terminal UI |
| `g add <profile>` | Create a profile |
| `g edit <profile>` | Edit a profile |
| `g list` | List saved profile names |
| `g show <profile>` | Show profile details |
| `g remove <profile>` | Remove a profile |
| `g use <profile>` | Apply a profile |
| `g unuse` | Remove the identity applied by `g` |
| `g info` | Show the profile matching the current configuration |
| `g info --short` | Print only the matching profile name, or nothing when unmanaged or outside a repository (handy for shell prompts) |
| `g doctor` | Check profiles for missing signing key files, undeclared SSH host aliases, and a missing `gpg.ssh.allowedSignersFile`; exits 1 on errors |
| `g export <profile>` | Print a profile as TOML |
| `g import <profile> [file]` | Import a profile from TOML (file or stdin) |
| `g completion <shell>` | Print a shell completion script |
| `g -C <path> <command>` | Run as if started in `<path>`, like `git -C` |

Run `g <command> --help` for all options. Every profile field has a flag, so `g` works without a TTY:

```sh
g add personal --name "Ada Lovelace" --email "ada@example.com"

g add work \
  --name "Ada Lovelace" \
  --email "ada@company.example" \
  --signing-key "ABC123" \
  --ssh-host github-work

g edit work --email "new-address@company.example"
g -C ../my-project use work
```

The terminal UI and prompts need a TTY. In CI, pass at least `--name` and `--email` to `g add`. Success messages go to stderr; stdout receives only the bare profile name, so scripts can capture it.

## Shell completion

Add the matching line to your shell configuration after `g` is on your `PATH`, then open a new shell. `g use <Tab>` lists saved profile names.

| Shell | Configuration file | Line to add |
| --- | --- | --- |
| Bash | `~/.bashrc` | `eval "$(g completion bash)"` |
| Zsh | `~/.zshrc`, after `compinit` | `eval "$(g completion zsh)"` |
| Fish | `~/.config/fish/config.fish` | `g completion fish \| source` |

If your `~/.zshrc` has no `compinit` call, add `autoload -Uz compinit` and `compinit` on separate lines before the `g` line. Elvish, Nushell, and PowerShell are also supported through `g completion <shell>`.

## How it works

**Profile store.** Profiles live in `$HOME/.config/git-config-manager/config.toml`. Set `G_CONFIG_DIR` to use a different directory, for example in tests or isolated automation. Writes are atomic.

**Scope.** `g use` and `g unuse` change the current repository's local configuration. Run directly from your home directory, they change the global configuration instead.

**What `g use` writes.**

| Profile field | Git configuration |
| --- | --- |
| Name, email | `user.name`, `user.email` |
| Signing key | `user.signingkey`, `commit.gpgsign`, `gpg.format`; for SSH keys in a repository, also `gpg.ssh.allowedSignersFile` and `.git/ssh/g-allowed-signers` |
| SSH host alias | SSH fetch and push URLs of every remote |
| SSH authentication key | `core.sshCommand` and `.git/ssh/g-auth.pub` |
| (bookkeeping) | A `[g]` section with the original values and the last applied URLs, used by `g unuse` |

**Failure handling.** `g` validates the profile, the SSH alias, and key files first. If any write fails, it restores the previous identity and remote configuration.

Linked worktrees and repositories with a separate Git directory are supported; managed file paths are recorded relative to the Git common directory, and the allowed signers path is absolute where a relative path would not resolve.

## AI agents

[`skills/g/SKILL.md`](skills/g/SKILL.md) is an agent skill that teaches coding agents to manage identities with `g` safely. Copy or symlink the `skills/g` directory into your agent's skills directory, for example `~/.claude/skills/g`.

## Development

Contributor setup, commands, and conventions are in [`AGENTS.md`](AGENTS.md). In short:

```sh
mise install
mise x -- hk install --mise
mise x -- mbx test
mise run check
```

<details>
<summary><strong>Release process</strong></summary>

Pushing a `v*` tag builds Linux x86_64 and ARM64 binaries for both musl and GNU, plus a macOS Apple Silicon binary. On Linux, `install.sh` prefers a GNU build when the release provides one and the host has glibc 2.17 or later. Otherwise, it installs the static musl build. The workflow signs a Packslip manifest and publishes a GitHub release with `SHA256SUMS`. The tag must match the version in `Cargo.toml`. Branch pushes never trigger release builds.

```sh
# Runs checks, bumps Cargo.toml and Cargo.lock, prepends the git-cliff changelog section, commits, and tags.
mise run release
git push --follow-tags
```

</details>

## License

Released under the MIT License.

---

<div align="center">

Built for developers who use more than one Git identity.

</div>
