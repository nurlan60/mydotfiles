export COLORTERM=truecolor
export EDITOR=nvim

# nnn config
export NNN_FIFO=/tmp/nnn.fifo
export NNN_COLORS='4321'
export NNN_PLUG='z:autojump;u:umounttree;i:-!viewer.zsh "$nnn"'
export NNN_SSHFS='sshfs -o follow_symlinks'


if [[ `uname` == "Darwin" ]]; then
  export PATH="/Users/nurlan/.local/bin:$PATH"
  # Homebrew config
  eval "$(/opt/homebrew/bin/brew shellenv)"
  # libarchive
  export PKG_CONFIG_PATH="/opt/homebrew/opt/libarchive/lib/pkgconfig"
else
  export PATH="/home/nurlan/.local/bin:$PATH"
  # >>> tex-suite >>>
  export TEX_SUITE_DATA='/home/nurlan/.local/share/tex-suite'
  export TEXMFLOCAL='/home/nurlan/.local/share/tex-suite/texmf'
  # <<< tex-suite <<<
fi
