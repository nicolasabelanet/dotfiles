# 🏠 Dotfiles --- Portable, Declarative Shell Environment

A clean, modular, and fully reproducible dotfiles setup built around
**GNU Stow**, **Zsh**, and a curated collection of CLI enhancements.\
This repository provides a cohesive development environment with
consistent behaviors across macOS and Linux.

------------------------------------------------------------------------

## 🧠 Overview

This dotfiles system follows a simple philosophy:

-   **Declarative layout** --- every directory mirrors its target
    location in `$HOME`.
-   **Symlink-based installation** --- powered by GNU Stow for safe,
    reversible config management.
-   **Extensible shell environment** --- modern CLI defaults using Zsh,
    Neovim, fzf, and zoxide.
-   **Portable by design** --- clone, stow, and you're instantly at home
    on any machine.

Key features include:

-   A tuned Zsh environment with autoloaded functions, enhanced
    navigation, and visual improvements.
-   Rich `fzf` theming for interactive fuzzy search.
-   Automatic PATH setup for local tools and Rust crates.
-   Strong Neovim integration with standardized editor defaults.
-   Modular per-feature configuration to keep the system clean and
    maintainable.

------------------------------------------------------------------------

## 🚀 Installation

### 1. Clone the repository

``` bash
cd ~
git clone https://github.com/yourusername/dotfiles.git
cd dotfiles
```

------------------------------------------------------------------------

### 2. Link everything into `$HOME`

The repository mirrors `$HOME` directly, so stow the whole directory:

``` bash
cd ~/dotfiles
stow -n -v -t ~ .   # dry run: shows what would be linked and any conflicts
stow -t ~ .
```

`stow`:

-   Creates directory structures automatically\
-   Symlinks files without overwriting\
-   Keeps the repository cleanly mapped to `$HOME`

Existing files block a link; move them aside first (or use `--adopt` to
pull them into the repo, then review with `git diff`).

To remove the links:

``` bash
stow -D -t ~ .
```

### 3. Machine-only settings and secrets

Anything that should not be committed (API keys, work-only settings) goes in
`~/.zshrc.local`, which `.zshrc` loads last if it exists. It is listed in
`.gitignore`.

``` bash
touch ~/.zshrc.local && chmod 600 ~/.zshrc.local
```

------------------------------------------------------------------------

## 🧩 Shell Features

### Zsh Environment

One configuration for macOS and Linux:

| File            | Purpose                                                        |
|-----------------|----------------------------------------------------------------|
| `.zshrc`        | Shared entry point: PATH, editor, fzf, tool integrations       |
| `.zshrc.macos`  | macOS only (Homebrew PATH); loaded when `$OSTYPE` is `darwin*`  |
| `.zshrc.linux`  | Linux only; loaded when `$OSTYPE` is `linux*`                   |
| `.librc`        | Kali-style prompt, vi mode with block/beam cursor, completion, history, autosuggestions and syntax highlighting |
| `~/.zshrc.local`| Machine-only settings and secrets (not in git)                 |

Includes:

-   Aliases and overrides (`vim → nvim`, `ls → eza` when installed)
-   PATH setup (`~/.local/bin`, `~/go/bin`, bun, Cargo), skipping
    directories that don't exist
-   Completions autoloaded from `~/.zfunc` and `~/.zsh_functions`
-   Integrations, each enabled only if the tool is installed:
    -   **fzf** (themed defaults, Ctrl-R / Ctrl-T / Alt-C key bindings)
    -   **zoxide** (fast directory jumping as `cd`)
    -   **bun**, **uv** completions and **nvm** (loaded with `--no-use`
        for fast startup)
-   Plugins found in Homebrew (`/opt/homebrew/share`, `/usr/local/share`)
    or Linux package (`/usr/share`) locations
-   `Ctrl-P` toggles between the one-line and two-line prompt

------------------------------------------------------------------------

### FZF Theming

A global style configuration inspired by Tokyo Night:

-   Custom color palette\
-   Rounded borders\
-   Inline-right info layout

Applies to all tools invoking `fzf`.

------------------------------------------------------------------------

## 🧪 Verification

### PATH

``` bash
echo $PATH | grep -q "$HOME/.local/bin"
```

### fzf

``` bash
bindkey '^R'   # should print fzf-history-widget
```

### zoxide

``` bash
zoxide query ~
```

------------------------------------------------------------------------

## ⚙️ Adding New Tools

### Add a script

``` bash
cp my-tool .local/bin/
chmod +x .local/bin/my-tool
stow .local
```

### Add a module

    dotfiles/
        starship/
            .config/starship.toml

``` bash
stow starship
```

------------------------------------------------------------------------

## ⚠️ Notes

  ----------------------------------------------------------------------------
  Area             Limitation                     Recommendation
  ---------------- ------------------------------ ----------------------------
  Conflicts        Stow won't overwrite existing  Move or rename conflicting
                   files                          files

  Cross-platform   OS-specific settings           Put them in `.zshrc.macos`
                                                  or `.zshrc.linux`, not in
                                                  `.zshrc`

  Repo growth      Can become large               Keep modules isolated

  Script changes   Requires re-stowing            Run `stow .local` after
                                                  updates
  ----------------------------------------------------------------------------

------------------------------------------------------------------------

## 📚 License

MIT License © 2025 Your Name\
Use, modify, and adapt freely.
