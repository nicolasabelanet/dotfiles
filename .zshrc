# export TERM="xterm-color"
# export CLICOLOR=1
# export LSCOLORS=ExGxCxDxCxegedabagaced

# Kali
. ~/.kalirc

# Vim like cursor
. ~/.blockrc

export PATH="/home/nabelanet/.cargo/bin/:$PATH"
export PATH="/home/nabelanet/.local/bin/:$PATH"

export FZF_DEFAULT_OPTS="
  --color=fg:#c0caf5,bg:#1a1b26,hl:#bb9af7
	--color=fg+:#c0caf5,bg+:#1a1b26,hl+:#7dcfff
	--color=info:#7aa2f7,prompt:#7dcfff,pointer:#7dcfff 
	--color=marker:#9ece6a,spinner:#9ece6a,header:#9ece6a
  --cycle 
  --border=rounded 
  --info=inline-right
"

alias vim=nvim
alias vi=nvim
export EDITOR=nvim

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

eval "$(zoxide init --cmd cd zsh)"
fpath+=${ZDOTDIR:-~}/.zsh_functions
