#!/usr/bin/env zsh
# Purpose: Shared environment variables for all environments
# Loaded: By core/init.zsh early in the startup process
# Dependencies: None

# ============================================================================
# Editor
# ============================================================================

# Default editor (override in private/local.zsh if needed)
export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-vim}"

# ============================================================================
# Pager
# ============================================================================

# Use less as default pager
export PAGER="less"

# Less options:
# -R: Raw color codes
# -F: Quit if one screen
# -X: Don't clear screen on exit
# -i: Case-insensitive search
export LESS="-RFXi"

# ============================================================================
# History
# ============================================================================

# Zsh history file location
export HISTFILE="${HOME}/.zsh_history"

# Number of commands to remember in history
export HISTSIZE=10000
export SAVEHIST=10000

# ============================================================================
# Language and Locale
# ============================================================================

# Set language and locale (override in private/local.zsh if needed)
export LANG="${LANG:-en_US.UTF-8}"
export LC_ALL="${LC_ALL:-en_US.UTF-8}"

# ============================================================================
# Colors
# ============================================================================

# Enable colors in ls (if not already set by OS-specific config)
export CLICOLOR=1

# Define colors for ls
export LSCOLORS=ExFxBxDxCxegedabagacad

# Enable colored output for grep
export GREP_COLOR='1;32'

# ============================================================================
# Development
# ============================================================================

# Default to not sending telemetry for various tools
export DO_NOT_TRACK=1
export HOMEBREW_NO_ANALYTICS=1
export NEXT_TELEMETRY_DISABLED=1

# ============================================================================
# XDG Base Directory Specification
# ============================================================================

# Define XDG directories (many modern tools respect these)
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_STATE_HOME="${HOME}/.local/state"

# ============================================================================
# Custom Paths
# ============================================================================

# User's custom bin directory
add_to_path "${HOME}/bin"
add_to_path "${HOME}/.local/bin"
