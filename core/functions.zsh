#!/usr/bin/env zsh
# Purpose: Shared functions for all environments
# Loaded: By .zshrc after modular configs
# Dependencies: core/init.zsh

# ============================================================================
# Man Pages
# ============================================================================

# Colorize man pages for better readability
# Source: https://boredzo.org/blog/archives/2016-08-15/colorized-man-pages-understood-and-customized
man() {
  env \
    LESS_TERMCAP_mb=$'\e[1;31m' \
    LESS_TERMCAP_md=$'\e[1;31m' \
    LESS_TERMCAP_me=$'\e[0m' \
    LESS_TERMCAP_se=$'\e[0m' \
    LESS_TERMCAP_so=$'\e[1;44;33m' \
    LESS_TERMCAP_ue=$'\e[0m' \
    LESS_TERMCAP_us=$'\e[1;32m' \
      man "$@"
}
# Color codes explained:
# mb/md (bold/blinking): bold red (1;31m)
# me/se/ue (end modes): reset (0m)
# so (standout): bold yellow on blue background (1;44;33m)
# us (underline): bold green (1;32m)

# ============================================================================
# Directory Navigation
# ============================================================================

# Create directory and cd into it
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Go up N directories
up() {
  local count="${1:-1}"
  local path=""
  for ((i=0; i<count; i++)); do
    path="../${path}"
  done
  cd "${path}" || return
}

# ============================================================================
# File Operations
# ============================================================================

# Backup a file with timestamp
backup() {
  local file="$1"
  if [[ -f "${file}" ]]; then
    cp "${file}" "${file}.backup.$(date +%Y%m%d_%H%M%S)"
    echo "Backed up: ${file}"
  else
    echo "File not found: ${file}"
    return 1
  fi
}

# Find file by name (case-insensitive)
ff() {
  find . -iname "*$1*"
}

# Find file by name and show size
ffs() {
  find . -iname "*$1*" -exec ls -lh {} \;
}

# ============================================================================
# Text Processing
# ============================================================================

# Search in files (grep recursively)
search() {
  local pattern="$1"
  local path="${2:-.}"
  grep -r "${pattern}" "${path}"
}

# Count lines of code in current directory
loc() {
  find . -type f \( -name "*.js" -o -name "*.ts" -o -name "*.jsx" -o -name "*.tsx" -o -name "*.py" -o -name "*.rb" -o -name "*.go" -o -name "*.java" -o -name "*.c" -o -name "*.cpp" -o -name "*.sh" -o -name "*.zsh" \) -exec wc -l {} + | sort -n
}

# ============================================================================
# Archive Operations
# ============================================================================

# Create tar.gz archive
targz() {
  tar -czf "$1.tar.gz" "$1"
  echo "Created: $1.tar.gz"
}

# Extract various archive types
extract() {
  if [[ -f "$1" ]]; then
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
      *) echo "Cannot extract '$1' - unknown archive type" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# ============================================================================
# Development Helpers
# ============================================================================

# Find and kill process by name
killp() {
  local process="$1"
  pkill -f "${process}"
  echo "Killed processes matching: ${process}"
}

# Find process by port
port() {
  lsof -i ":$1"
}

# Start simple HTTP server
serve() {
  local port="${1:-8000}"
  if command_exists python3; then
    echo "Starting HTTP server on port ${port}..."
    python3 -m http.server "${port}"
  elif command_exists python; then
    echo "Starting HTTP server on port ${port}..."
    python -m SimpleHTTPServer "${port}"
  else
    echo "Python not found. Cannot start HTTP server."
    return 1
  fi
}

# ============================================================================
# Git Helpers
# ============================================================================

# Git clone and cd into directory
gclonecd() {
  local repo="$1"
  local dir=$(basename "${repo}" .git)
  git clone "${repo}" && cd "${dir}"
}

# Show git branch in current directory
current-branch() {
  git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "Not a git repository"
}

# ============================================================================
# System Information
# ============================================================================

# Show system info
sysinfo() {
  echo "=== System Information ==="
  echo "Hostname: $(hostname)"
  echo "OS: ${ZSH_OS_TYPE}"
  echo "Shell: ${SHELL}"
  echo "User: ${USER}"
  echo "Home: ${HOME}"
  echo "PWD: ${PWD}"
  echo "Zsh Config: ${ZSH_CONFIG}"
  echo "Environment: ${ZSH_ENVIRONMENT}"
  echo "=========================="
}

# ============================================================================
# Zsh Configuration Helpers
# ============================================================================

# Update zsh configuration from git
zsh-update() {
  if [[ -d "${ZSH_CONFIG}/.git" ]]; then
    echo "Updating zsh configuration..."
    (cd "${ZSH_CONFIG}" && git pull)
    echo "Reloading configuration..."
    source ~/.zshrc
  else
    echo "Zsh configuration is not a git repository"
    return 1
  fi
}

# Edit zsh configuration
zsh-edit() {
  cd "${ZSH_CONFIG}" && ${EDITOR:-vim} .
}

# Show which config files are being loaded
zsh-debug() {
  echo "=== Zsh Configuration Debug ==="
  echo "Config Directory: ${ZSH_CONFIG}"
  echo "OS Type: ${ZSH_OS_TYPE}"
  echo "Hostname: ${ZSH_HOSTNAME}"
  echo "Environment: ${ZSH_ENVIRONMENT}"
  echo ""
  echo "Files being loaded:"
  echo "  ✓ ${ZSH_CONFIG}/.zshrc"
  echo "  ✓ ${ZSH_CONFIG}/core/init.zsh"
  echo "  ✓ ${ZSH_CONFIG}/core/oh-my-zsh.zsh"
  [[ -f "${ZSH_CONFIG}/os/${ZSH_OS_TYPE}.zsh" ]] && echo "  ✓ ${ZSH_CONFIG}/os/${ZSH_OS_TYPE}.zsh"
  [[ -f "${ZSH_CONFIG}/environments/${ZSH_ENVIRONMENT}.zsh" ]] && echo "  ✓ ${ZSH_CONFIG}/environments/${ZSH_ENVIRONMENT}.zsh"
  [[ -f "${ZSH_CONFIG}/hosts/${ZSH_HOSTNAME}.zsh" ]] && echo "  ✓ ${ZSH_CONFIG}/hosts/${ZSH_HOSTNAME}.zsh"
  [[ -f "${ZSH_CONFIG}/private/local.zsh" ]] && echo "  ✓ ${ZSH_CONFIG}/private/local.zsh"
  echo "================================"
}
