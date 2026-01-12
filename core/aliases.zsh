#!/usr/bin/env zsh
# Purpose: Shared aliases for all environments
# Loaded: By .zshrc after modular configs
# Dependencies: core/init.zsh

# ============================================================================
# Navigation
# ============================================================================

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# Go back to previous directory
alias -- -='cd -'

# ============================================================================
# File Listing
# ============================================================================

# Note: Oh-My-Zsh already sets 'ls' with color flags
# These aliases build on top of that

# List in long format
alias l='ls -lh'

# List all files including hidden
alias la='ls -lAh'

# List in long format with all files
alias ll='ls -lAh'

# List only directories
alias lsd='ls -ld *(/)'

# ============================================================================
# File Operations
# ============================================================================

# Create parent directories as needed
alias mkdir='mkdir -p'

# Human-readable sizes
alias du='du -h'
alias df='df -h'

# ============================================================================
# Git Aliases (complementing Oh-My-Zsh git plugin)
# ============================================================================

alias g='git'
alias gst='git status'
alias glog='git log --oneline --graph --decorate'
alias gaa='git add --all'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gpull='git pull'
alias gpush='git push'

# ============================================================================
# Shortcuts
# ============================================================================

# Clear screen
alias c='clear'

# Reload zsh configuration
alias reload='source ~/.zshrc && echo "Zsh configuration reloaded"'

# Edit zsh configuration
alias zshconfig='${EDITOR:-vim} ~/.config/zsh'

# List all zsh config files
alias zshls='ls -lh ~/.config/zsh/**/*.zsh'

# ============================================================================
# Safety
# ============================================================================

# Confirm before overwriting
alias cp='cp -i'
alias mv='mv -i'

# ============================================================================
# Networking
# ============================================================================

# Get public IP address
alias myip='curl -s ifconfig.me'
alias localip='ipconfig getifaddr en0 2>/dev/null || hostname -I 2>/dev/null | awk "{print \$1}"'

# Ping with limited count
alias ping='ping -c 5'

# ============================================================================
# Process Management
# ============================================================================

# Search for process
alias psg='ps aux | grep -v grep | grep -i -e VSZ -e'

# ============================================================================
# Misc
# ============================================================================

# Print PATH with each entry on separate line
alias path='echo -e ${PATH//:/\\n}'

# Get week number
alias week='date +%V'

# Timer - usage: timer 25 (for 25 seconds)
alias timer='sleep'
