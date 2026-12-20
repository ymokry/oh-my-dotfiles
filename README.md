# Oh My Dotfiles

To load and run the installer on a fresh system, run:
```sh
curl -sSf -L https://raw.githubusercontent.com/ymokry/oh-my-dotfiles/main/install | sh -s
```

## Requirements and setup

- Installer requires `curl`, `unzip`, and `bash`.
- `setup` requires `git` and `stow`; it initializes/updates git submodules and links configs with stow.
- Plugins under `zsh/.config/zsh/plugins` are git submodules. Initialize them with `git submodule update --init` or run `setup`.
- tmux plugins use tpm and install into `~/.config/tmux/plugins` on the first tmux start. The directory is gitignored. Press `prefix + I` to install plugins manually.

## Stow layout and secrets

The `zsh` package exposes `.zshrc`, `.zshenv`, `.hushlogin`, and
`.config/zsh`. Package-root symlinks `zsh/.zshrc` and `zsh/.zshenv` point into
`.config/zsh/` consistently.

The optional `zsh/.config/zsh/.secret.zshenv` file is gitignored and sourced by
`.zshenv` only if it is owned by the current user and has no group/world
permissions (`chmod 600` recommended); otherwise it is refused with a warning.

## Zsh configuration

The zsh setup is split into two layers:

- **`.zshenv`** (process-wide, loaded by every zsh): XDG defaults, PATH,
  secrets, toolchain environment (Homebrew, editor, Go, Rust, Yarn, Bun,
  Docker, pi), and `override.env.zsh` for platform-specific environment
  overrides.
- **`.zshrc`** (interactive only): history options, aliases/functions,
  keybindings, prompt, completions, and deferred plugin integrations.

Environment-only modules are `source`d from `.zshenv`; interactive modules
are loaded from `.zshrc` (sync or via `zsh-defer`). Gitignored optional hooks:
`override.env.zsh` for environment overrides and `override.zsh` for late
interactive overrides. Set `ZSH_DEBUG=1` to disable `zsh-defer` output
suppression while debugging.

## Development checks

- Syntax-check zsh config: `_scripts/check-zsh.sh`
- Profile shell startup: `ZSH_PROFILE=1 zsh -i`
- ShellCheck, if installed, is only used for bash/sh setup scripts; zsh files
  are not supported by ShellCheck.
