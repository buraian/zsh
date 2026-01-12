#!/usr/bin/env zsh
# Purpose: Linux-specific configuration
# Loaded: By loader when ZSH_OS_TYPE=linux
# Dependencies: core/init.zsh

# ============================================================================
# PATH Setup
# ============================================================================

# Add local bin to PATH
add_to_path "${HOME}/.local/bin"
add_to_path "${HOME}/bin"

# ============================================================================
# Development Tools
# ============================================================================

# fnm (Fast Node Manager) - if installed on Linux
if command_exists fnm; then
  eval "$(fnm env --use-on-cd)"
fi

# rbenv (Ruby environment manager)
if command_exists rbenv; then
  eval "$(rbenv init - zsh)"
fi

# pyenv (Python environment manager)
if command_exists pyenv; then
  eval "$(pyenv init -)"
fi

# ============================================================================
# Linux-Specific Aliases
# ============================================================================

# Enable color support
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias diff='diff --color=auto'

# List files
alias ll='ls -lh'
alias la='ls -lAh'
alias l='ls -CF'

# Use 'open' like macOS (use xdg-open)
alias open='xdg-open'

# System updates (Debian/Ubuntu)
if command_exists apt; then
  alias update='sudo apt update && sudo apt upgrade'
  alias install='sudo apt install'
  alias remove='sudo apt remove'
  alias search='apt search'
fi

# System updates (RedHat/Fedora/CentOS)
if command_exists dnf; then
  alias update='sudo dnf update'
  alias install='sudo dnf install'
  alias remove='sudo dnf remove'
  alias search='dnf search'
elif command_exists yum; then
  alias update='sudo yum update'
  alias install='sudo yum install'
  alias remove='sudo yum remove'
  alias search='yum search'
fi

# System shortcuts
alias syslog='sudo journalctl -f'
alias ports='sudo netstat -tulpn'
alias services='systemctl list-units --type=service'

# Disk usage
alias disk='df -h'
alias usage='du -sh'

# ============================================================================
# Linux-Specific Functions
# ============================================================================

# Extract archives automatically based on extension
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2) tar xjf "$1" ;;
      *.tar.gz) tar xzf "$1" ;;
      *.bz2) bunzip2 "$1" ;;
      *.rar) unrar x "$1" ;;
      *.gz) gunzip "$1" ;;
      *.tar) tar xf "$1" ;;
      *.tbz2) tar xjf "$1" ;;
      *.tgz) tar xzf "$1" ;;
      *.zip) unzip "$1" ;;
      *.Z) uncompress "$1" ;;
      *.7z) 7z x "$1" ;;
      *) echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# ============================================================================
# Linux-Specific Environment Variables
# ============================================================================

# Set BROWSER for Linux
if command_exists xdg-open; then
  export BROWSER="xdg-open"
fi

# Set editor
export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-vim}"
