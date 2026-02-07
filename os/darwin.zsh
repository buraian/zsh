#!/usr/bin/env zsh
# Purpose: macOS-specific configuration
# Loaded: By loader when ZSH_OS_TYPE=darwin
# Dependencies: core/init.zsh

# ============================================================================
# Homebrew Setup
# ============================================================================

# Add Homebrew sbin to PATH
export PATH="/usr/local/sbin:$PATH"

# Initialize Homebrew environment
# This sets up PATH, MANPATH, and other Homebrew variables
if [[ -f "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -f "/usr/local/bin/brew" ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# ============================================================================
# Development Tools
# ============================================================================

# fnm (Fast Node Manager)
# Automatically use Node version specified in .node-version or .nvmrc
if command_exists fnm; then
  eval "$(fnm env --use-on-cd)"
fi

# pyenv (Python environment manager)
if command_exists pyenv; then
  export PYENV_ROOT="$HOME/.pyenv"
  [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init - zsh)"
fi

# ============================================================================
# Application Paths
# ============================================================================

# Sublime Text command line tool
if [[ -d "/Applications/Sublime Text.app/Contents/SharedSupport/bin" ]]; then
  append_to_path "/Applications/Sublime Text.app/Contents/SharedSupport/bin"
fi

# Visual Studio Code command line tool (code)
if [[ -d "/Applications/Visual Studio Code.app/Contents/Resources/app/bin" ]]; then
  append_to_path "/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
fi

# ============================================================================
# macOS-Specific Aliases
# ============================================================================

# SourceTree
if [[ -f "/Applications/SourceTree.app/Contents/Resources/stree" ]]; then
  alias stree="/Applications/SourceTree.app/Contents/Resources/stree"
fi

# Show/hide hidden files in Finder
alias show-hidden="defaults write com.apple.finder AppleShowAllFiles YES && killall Finder"
alias hide-hidden="defaults write com.apple.finder AppleShowAllFiles NO && killall Finder"

# Flush DNS cache
alias flush-dns="sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder"

# Empty trash
alias empty-trash="sudo rm -rf ~/.Trash/*"

# Lock screen
alias lock="/System/Library/CoreServices/Menu\ Extras/User.menu/Contents/Resources/CGSession -suspend"

# Get macOS software updates and update Homebrew, npm, and gem packages
alias update-all="sudo softwareupdate -i -a; brew update; brew upgrade; brew cleanup"

# ============================================================================
# macOS-Specific Functions
# ============================================================================

# Open man pages in Preview.app
if command_exists pman; then
  # Already defined elsewhere
else
  pman() {
    man -t "$@" | open -f -a Preview
  }
fi

# Quick Look a file
ql() {
  qlmanage -p "$@" &> /dev/null
}

# ============================================================================
# iTerm2 Integration
# ============================================================================

# iTerm2 Shell Integration
if [[ -f "${HOME}/.iterm2_shell_integration.zsh" ]]; then
  source "${HOME}/.iterm2_shell_integration.zsh"
fi

# ============================================================================
# macOS-Specific Environment Variables
# ============================================================================

# NOTE: GNU coreutils can be added to PATH, but it changes ls behavior
# If you want GNU ls, uncomment the lines below AND update the ls alias
# if [[ -d "/opt/homebrew/opt/coreutils/libexec/gnubin" ]]; then
#   add_to_path "/opt/homebrew/opt/coreutils/libexec/gnubin"
#   # Override Oh-My-Zsh's ls alias to use GNU ls flags
#   alias ls='ls --color=auto'
# fi

# Set BROWSER for macOS
export BROWSER="open"
