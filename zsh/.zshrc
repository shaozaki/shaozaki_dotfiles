# ENVIRONMENT VARIABLES
export EDITOR='nvim'
export VISUAL='nvim'
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_OPTS="--preview 'fzf-preview {}' --bind 'ctrl-/:change-preview-window(down|hidden|)'"
export SPICETIFY_INSTALL="$HOME/.spicetify"
export PATH="$SPICETIFY_INSTALL:$PATH"

# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# HISTORY
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
HISTDUP=erase
setopt appendhistory sharehistory
setopt hist_ignore_space hist_ignore_dups hist_ignore_all_dups hist_save_no_dups

# ALIASES & COMPLETION STYLING
alias ls='ls --color'
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':completion:*:*:cd:*:*' fzf-preview 'ls -1 -a --color=always $realpath'
zstyle ':completion:*:*:*:*:*' fzf-preview 'fzf-preview $realpath'
zstyle ':completion:*:*:z:*' fzf-preview 'ls -1 -a --color=always $realpath'

# ZINIT CORE
ZINIT_HOME="$HOME/.local/share/zinit/zinit.git"
if [[ ! -f $ZINIT_HOME/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager...%f"
    command mkdir -p "$(dirname $ZINIT_HOME)" && command chmod g-rwX "$(dirname $ZINIT_HOME)"
    command git clone https://github.com/zdharma-continuum/zinit "$ZINIT_HOME" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi
source "$ZINIT_HOME/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# ZINIT ANNEXES
zinit light-mode for \
    zdharma-continuum/zinit-annex-rust

# VI MODE (dimuat sebelum plugin ZLE lain; keybind ^p/^n & fzf dipasang di zvm_after_init)
function zvm_after_init() {
    bindkey '^p' history-search-backward
    bindkey '^n' history-search-forward
    source <(fzf --zsh)
}
zinit light-mode for \
    jeffreytse/zsh-vi-mode

# PROMPT THEME & ZOXIDE
eval "$(oh-my-posh init zsh --config ~/.config/omp/theme.json)"
eval "$(zoxide init zsh)"
#eval "$(direnv hook zsh)"

eval "$(mise activate)"

# TURBO PLUGINS & SNIPPETS (wait lucid)
# 1. Completions & OMZ snippets
zinit wait"0a" lucid light-mode for \
    blockf atpull'zinit creinstall -q .' \
        zsh-users/zsh-completions \
    OMZP::git \
    OMZP::sudo \
    OMZP::archlinux \
    OMZP::command-not-found \
    OMZ::plugins/common-aliases/common-aliases.plugin.zsh

# 2. Compinit (cache -C jika .zcompdump < 24 jam) + fzf-tab + autopair + dart completion
function _zinit_compinit() {
    zmodload zsh/datetime 2>/dev/null
    zmodload -F zsh/stat b:zstat 2>/dev/null
    local dump="${ZDOTDIR:-$HOME}/.zcompdump"
    local mtime=0
    [[ -f "$dump" ]] && zstat -A mtime +mtime "$dump" 2>/dev/null
    if [[ -f "$dump" ]] && (( EPOCHSECONDS - mtime < 86400 )); then
        ZINIT[COMPINIT_OPTS]="-C"
    else
        ZINIT[COMPINIT_OPTS]=""
    fi
    zicompinit
    zicdreplay
}

zinit wait"0b" lucid light-mode for \
    atinit"_zinit_compinit" \
    atload"[[ -f $HOME/.dart-cli-completion/zsh-config.zsh ]] && . $HOME/.dart-cli-completion/zsh-config.zsh || true" \
        aloxaf/fzf-tab \
        hlissner/zsh-autopair

# 3. Autosuggestions & Syntax Highlighting (dimuat paling akhir)
zinit wait"0c" lucid light-mode for \
    atload"_zsh_autosuggest_start" \
        zsh-users/zsh-autosuggestions \
        zsh-users/zsh-syntax-highlighting
