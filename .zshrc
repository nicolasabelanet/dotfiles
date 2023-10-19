# ACAD 
. ~/.acadrc

# Kali
. ~/.kalirc

# Vim like block cursor
. ~/.blockrc

# FZF color settings
export FZF_DEFAULT_OPTS=$FZF_DEFAULT_OPTS' --color=fg:#c8d3f5,bg:#1e2030,hl:#c8d3f5 --color=fg+:#c8d3f5,bg+:#1e2030,hl+:#c8d3f5 --color=info:#545c7e,prompt:#c099ff,pointer:#c099ff --color=marker:#87ff00,spinner:#c099ff,header:#c8d3f5'

if [[ "$OSTYPE" == "darwin"* ]]; then
  export PATH="/opt/homebrew/bin:$PATH"
  export PATH="/Users/nicolasabelanet/.local/bin:$PATH"
fi

bindkey -s ^f "^ctmux-sessions\n"


