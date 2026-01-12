#!/usr/bin/env zsh
# Purpose: Oh-My-Zsh configuration and initialization
# Loaded: By .zshrc after core/init.zsh
# Dependencies: core/init.zsh

# Path to Oh-My-Zsh installation
export ZSH="${HOME}/.oh-my-zsh"

# Set theme - can be overridden via ZSH_CUSTOM_THEME environment variable
# For SSH/remote sessions, you might want to use a simpler theme
if [[ -n "${SSH_CONNECTION}" ]]; then
  ZSH_THEME="${ZSH_CUSTOM_THEME:-robbyrussell}"  # Lightweight theme for SSH
else
  ZSH_THEME="${ZSH_CUSTOM_THEME:-intheloop}"     # Full theme for local
fi

# Standard plugins to load
# Additional plugins can be added in OS-specific or host-specific configs
plugins=(
  git
)

# Disable auto-update prompts if on server/SSH
if [[ -n "${SSH_CONNECTION}" ]]; then
  DISABLE_AUTO_UPDATE="true"
fi

# Load Oh-My-Zsh framework
if [[ -f "${ZSH}/oh-my-zsh.sh" ]]; then
  source "${ZSH}/oh-my-zsh.sh"
else
  echo "Warning: Oh-My-Zsh not found at ${ZSH}" >&2
  echo "Please install Oh-My-Zsh or adjust the ZSH variable" >&2
fi

# Post-load customizations
# (This section runs after Oh-My-Zsh is loaded, allowing you to override its settings)

# Override Oh-My-Zsh's LSCOLORS with better visibility
# Format: directory, symlink, socket, pipe, executable, block, char, setuid, setgid, sticky, other-writable
# Colors: a=black, b=red, c=green, d=brown, e=blue, f=magenta, g=cyan, h=light grey, x=default
# Uppercase = bold
export LSCOLORS="ExGxFxdaCxDaDahbadacec"  # Better colors for visibility
# Or use the Oh-My-Zsh default (commented out to show what it was):
# export LSCOLORS="Gxfxcxdxbxegedabagacad"
