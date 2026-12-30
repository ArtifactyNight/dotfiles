# Night's Dotfiles

Zsh setup for macOS: [zinit](https://github.com/zdharma-continuum/zinit), [mise](https://mise.jdx.dev), [starship](https://starship.rs), fzf, zoxide, eza and delta.

## One-prompt installation

Paste this into Claude Code. It asks you once, then installs.

```text
Install https://github.com/ArtifactyNight/dotfiles on this Mac.

1. Clone it into a new temporary directory and read every file. Stop if anything looks unsafe.
2. If Homebrew is missing, stop and tell me how to install it.
3. Before changing anything, ask me with the AskUserQuestion tool: which Homebrew packages to install, which Node version to set as default, and whether to replace my ~/.zshrc. Show which of my current settings would be lost. Then do the remaining steps for what I chose, without asking again.
4. Run: brew install eza fzf zoxide mise starship git-delta ni
5. Back up ~/.zshrc and ~/.gitconfig next to the originals with a timestamp suffix.
6. Copy .zshrc to ~/.zshrc. If a safety guard blocks the write, do not work around it: give me the command to run.
7. Run: mise use -g node@<the version I chose, default 24>
8. In global git config, set core.pager=delta, interactive.diffFilter="delta --color-only", delta.navigate=true and merge.conflictStyle=zdiff3.
9. Run zsh -n ~/.zshrc and zsh -i -c exit. Fix install problems, such as broken Homebrew libraries, and report anything you could not fix.
10. Tell me the backup paths, which settings from my old ~/.zshrc are not in the new one, and to open a new terminal.
```
