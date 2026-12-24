# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt autocd
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/nurlan/.zshrc'
autoload -Uz compinit
compinit
# End of lines added by compinstall
######################################################
autoload -U add-zsh-hook

# common aliases
alias v="nvim"
alias :q="exit"

alias ls='eza --color=always --group-directories-first --icons'
alias ll='eza -la --icons --octal-permissions --group-directories-first'
alias l='eza -blGF --header --git --color=always --group-directories-first --icons'
alias llm='eza -lbGd --header --git --sort=modified --color=always --group-directories-first --icons' 
alias la='eza --long --all --group --group-directories-first'
alias lx='eza -lbhHigUmuSa@ --time-style=long-iso --git --color-scale --color=always --group-directories-first --icons'
alias lS='eza -1 --color=always --group-directories-first --icons'
alias lt='eza --tree --level=2 --color=always --group-directories-first --icons'
alias l.="eza -a | grep -E '^\.'"

alias mini="ssh nurlan@macmini.local"
alias mac="ssh nurlan@macbook.local"
alias asus="ssh nurlan@asus.local"
alias rpi="ssh nurlan@rpi.local"
alias rog="ssh nurlan@rog.local"
alias work="ssh work"

alias lg="lazygit"
alias gf='git fetch'
alias gs="git status"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gl="git pull"
alias gu="pushd ~/mydotfiles && git pull && popd"
alias gac="git add . && git commit -m" # + commit message
alias gst="git stash"
alias gsp="git stash; git pull"
alias gch="git checkout"
alias gcredential="git config credential.helper store"

# os-dependent aliases
if [[ `uname` == "Darwin" ]]; then
  alias codex-work='CODEX_HOME="$HOME/.codex-work" codex'
  alias gpt="open -n --env "CODEX_HOME=$HOME/.codex-work" -a ChatGPT"
  alias python="/opt/homebrew/bin/python3"
  alias pip="/opt/homebrew/bin/pip3"
  alias keys="leaf ~/.config/ghostty/ghostty-shortcuts.md"
  # source antidote
  source $(brew --prefix)/opt/antidote/share/antidote/antidote.zsh
else 
  source /usr/share/zsh-antidote/antidote.zsh
  # >>> tex-suite >>>
  export PATH='/home/nurlan/.local/bin':"$PATH"
  export TEX_SUITE_DATA='/home/nurlan/.local/share/tex-suite'
  export TEXMFLOCAL='/home/nurlan/.local/share/tex-suite/texmf'
  # <<< tex-suite <<<
  if [[ -z "$UMBRIEL_SOCKET" ]]; then
    local runtime_dir="${XDG_RUNTIME_DIR:-/run/user/$UID}"
    # (N) — не выдавать ошибку, если файлов нет; (om) — сортировать от самого свежего к старому
    local socks=($runtime_dir/umbriel-*.sock(Nom))
    if (( ${#socks} > 0 )); then
      export UMBRIEL_SOCKET="$socks[1]"
      export WAYLAND_DISPLAY="${${socks[1]:t:r}#umbriel-}"
    fi
  fi
fi   

# nnn helper
n ()
{
    if [[ "${NNNLVL:-0}" -ge 1 ]]; then
        exit
        return
    fi
    export NNN_TMPFILE="${XDG_CONFIG_HOME:-$HOME/.config}/nnn/.lastd"
    \nnn -u "$@"

    if [ -f "$NNN_TMPFILE" ]; then
            . "$NNN_TMPFILE"
            rm -f "$NNN_TMPFILE" > /dev/null
    fi
}

# yazi helper
function y() {
  if [ -n "$YAZI_LEVEL" ]; then
    exit
    return
  fi

  # Change the current working directory when exiting Yazi 
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

# Change Yazi's CWD to PWD on subshell exit
if [[ -n "$YAZI_ID" ]]; then
	function _yazi_cd() {
		ya emit cd "$PWD"
	}
	add-zsh-hook zshexit _yazi_cd
fi

# -- Use fd instead of fzf --
export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

# Use fd (https://github.com/sharkdp/fd) for listing path candidates.
# - The first argument to the function ($1) is the base path to start traversal
# - See the source code (completion.{bash,zsh}) for the details.
_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

# fzf init after zsh-vi-mod
zvm_after_init_commands+=('source <(fzf --zsh)')
# zoxide
eval "$(zoxide init zsh)"

# initialize plugins statically with ${ZDOTDIR:-~}/.zsh_plugins.txt
antidote load

# key bindings
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# Fastfetch
if ! [[ (-v YAZI_LEVEL) || (-v NNNLVL) ]]; then
    fastfetch --config examples/13
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
