# Oh My Dotfiles

To load and run the installer on a fresh system, run:

```sh
curl --proto '=https' --tlsv1.2 -sSf -L https://raw.githubusercontent.com/ymokry/oh-my-dotfiles/main/install | sh -s
```

## Requirements and setup

- The installer needs `curl`, `unzip`, and `bash`.
- `setup` needs `git` and `stow`. It initializes git submodules and links configs with stow.
- Plugins under `zsh/.config/zsh/plugins` are git submodules. Initialize them with `git submodule update --init` or run `setup`.
- tmux plugins use tpm and install into `~/.config/tmux/plugins` on the first tmux start. The directory is gitignored. Press `prefix + I` to install plugins manually.

## Stow layout and secrets

The `zsh` package exposes `.zshrc`, `.zshenv`, `.hushlogin`, and `.config/zsh`.
Package-root symlinks `zsh/.zshrc` and `zsh/.zshenv` point into `.config/zsh/`.

The optional `zsh/.config/zsh/.secret.zshenv` file is gitignored. `.zshenv`
sources it only if the current user owns it and it has no group/world
permissions. Use `chmod 600` on it. Otherwise, `.zshenv` refuses it with a
warning.

All secret keys must use an `op://` reference if possible.
A `!` command reference that resolves a key is also safe.
Storing a raw key is a security violation and must be fixed.

## Installer trust

The installer and fresh setup download and run current upstream scripts from
GitHub, Homebrew, bun, and rustup. They do not pin versions or checksums. The
tmux config also clones tpm and plugins from upstream on first start. Run the
install command only if you trust those sources.

## Zsh configuration

The zsh setup is split into two layers:

- **`.zshenv`** (process-wide, loaded by every zsh): XDG defaults, PATH, and
  secrets. It also sets toolchain environment for Homebrew, editor, Go, Rust,
  Yarn, Bun, Docker, and pi. It sources `override.env.zsh` for platform-specific
  environment overrides.
- **`.zshrc`** (interactive only): history options, aliases, functions,
  keybindings, prompt, and completions. It loads deferred plugin integrations.

Environment-only modules are `source`d from `.zshenv`. Interactive modules are
loaded from `.zshrc` (sync or with `zsh-defer`). Gitignored optional hooks are
`override.env.zsh` for environment overrides and `override.zsh` for late
interactive overrides. Set `ZSH_DEBUG=1` to disable `zsh-defer` output
suppression while debugging.

## Development checks

- Syntax-check zsh config: `_scripts/check-zsh.sh`
- Scan tracked files for raw keys: `_scripts/check-secrets.sh`
- Profile shell startup: `ZSH_PROFILE=1 zsh -i`
- ShellCheck, if installed, is only used for bash/sh setup scripts. ShellCheck
  does not support zsh files.
