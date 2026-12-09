# ~/.zshrc — shared by macOS and Linux
#
#   ~/.zshrc.macos / ~/.zshrc.linux   OS-specific setup (in this repo)
#   ~/.librc                          prompt, vi mode, completion, history, plugins
#   ~/.zshrc.local                    machine-only settings and secrets (NOT in git)

# ── OS-specific setup (PATH for system package managers, etc.) ──────────
case $OSTYPE in
    darwin*) [[ -f ~/.zshrc.macos ]] && . ~/.zshrc.macos ;;
    linux*)  [[ -f ~/.zshrc.linux ]] && . ~/.zshrc.linux ;;
esac

# ── PATH ─────────────────────────────────────────────────────────────────
export BUN_INSTALL="$HOME/.bun"
typeset -U path                 # drop duplicate entries (e.g. in nested shells)
# (N) skips directories that don't exist on this machine
path=(
    $BUN_INSTALL/bin(N)
    $HOME/.local/bin(N)
    $HOME/go/bin(N)
    $path
    $HOME/.cargo/bin(N)         # last, so system/Homebrew tools win on conflicts
)

# ── Shell setup: prompt, vi mode, completion, history, plugins ───────────
. ~/.librc

# ── Editor ───────────────────────────────────────────────────────────────
export EDITOR=nvim
FCEDIT=nvim
alias vim=nvim
alias vi=nvim

# ── Tools ────────────────────────────────────────────────────────────────
(( $+commands[eza] )) && alias ls="eza --icons=always"

# fzf: Tokyo Night colours + layout
export FZF_DEFAULT_OPTS="\
--color=fg:#c0caf5,bg:#1a1b26,hl:#bb9af7 \
--color=fg+:#c0caf5,bg+:#1a1b26,hl+:#7dcfff \
--color=info:#7aa2f7,prompt:#7dcfff,pointer:#7dcfff \
--color=marker:#9ece6a,spinner:#9ece6a,header:#9ece6a \
--cycle --border=rounded --info=inline-right"

# fzf key bindings (Ctrl-R history, Ctrl-T files, Alt-C dirs) and completion
if (( $+commands[fzf] )) && _fzf_init=$(fzf --zsh 2>/dev/null); then
    eval "$_fzf_init"                   # fzf 0.48+
    unset _fzf_init
elif [[ -f ~/.fzf.zsh ]]; then
    . ~/.fzf.zsh                        # older fzf installed from git
fi

# ── Completions (need compinit, which ~/.librc runs) ─────────────────────
[[ -s $BUN_INSTALL/_bun ]] && . $BUN_INSTALL/_bun
(( $+commands[uv] )) && eval "$(uv generate-shell-completion zsh)"

# ── nvm ──────────────────────────────────────────────────────────────────
export NVM_DIR="$HOME/.nvm"
[[ -s $NVM_DIR/nvm.sh ]] && . $NVM_DIR/nvm.sh --no-use
[[ -s $NVM_DIR/bash_completion ]] && . $NVM_DIR/bash_completion

# ── Machine-only settings and secrets (not in git) ───────────────────────
[[ -f ~/.zshrc.local ]] && . ~/.zshrc.local

# ── zoxide (must be last: it hooks into cd) ──────────────────────────────
(( $+commands[zoxide] )) && eval "$(zoxide init --cmd cd zsh)"
