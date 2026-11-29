
# Source system-wide NixOS bashrc first so you don't lose default PATH/aliases
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# Enable ble.sh for interactive shells
if [[ $- == *i* ]]; then
  source "$(blesh-share)/ble.sh"
fi

export EDITOR=nvim

export PATH="$HOME/.local/bin:$PATH"

eval "$(zoxide init bash)"

eval "$(fzf --bash)"

fastfetch
