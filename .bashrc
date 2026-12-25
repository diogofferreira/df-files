# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi

# Alias
. "$HOME/.bash/alias.sh"

# Custom bash configuration
. "$HOME/.bash/colors.sh"
. "$HOME/.bash/prompt.sh"

# Git completion
source ~/.dotfiles/.git-completion

# User specific exports
export VISUAL=vim
export EDITOR="$VISUAL"
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/local/lib

# To take advantage of multicore CPUs you can use the MAKEFLAGS variable.
# For example the equivalent of "make -j8" would be:
export MAKEFLAGS="-j8"

# Upate display env
dbus-update-activation-environment DISPLAY
. "$HOME/.cargo/env"

# Load pyenv automatically by appending
# the following to
# ~/.bash_profile if it exists, otherwise ~/.profile (for login shells)
# and ~/.bashrc (for interactive shells) :

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

export DXVK_STATE_CACHE=1
#export DXVK_HUD=1
export DXVK_ASYNC=1
export PATH="$HOME/.TinyTeX/bin/x86_64-linux:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
