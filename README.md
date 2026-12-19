# Oh My Dotfiles

To load and run the installer on a fresh system, run:
```sh
curl -sSf -L https://raw.githubusercontent.com/ymokry/oh-my-dotfiles/main/install | sh -s
```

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
