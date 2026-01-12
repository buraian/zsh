#!/usr/bin/env zsh
# Purpose: Personal environment configuration
# Loaded: When ZSH_ENVIRONMENT=personal
# Dependencies: core/init.zsh

# ============================================================================
# Personal Git Configuration
# ============================================================================

# Set personal git email (override if needed in private/local.zsh)
# git config --global user.email "your-personal@email.com"

# ============================================================================
# Personal Projects
# ============================================================================

# Personal projects directory
export PROJECTS="${HOME}/Projects"

# Aliases for quick navigation to personal projects
if [[ -d "${PROJECTS}" ]]; then
  alias proj='cd ${PROJECTS}'
fi

# ============================================================================
# Personal Development Tools
# ============================================================================

# Enable additional Oh-My-Zsh plugins for personal development
# Note: plugins array is already set in core/oh-my-zsh.zsh
# To add plugins, append them:
# plugins+=(docker docker-compose kubectl)

# ============================================================================
# Personal Aliases
# ============================================================================

# Quick access to dotfiles
alias dotfiles='cd ~/.config && ls'

# ============================================================================
# Personal Functions
# ============================================================================

# Example: Quick note taking
note() {
  local note_file="${HOME}/notes.txt"
  if [[ $# -eq 0 ]]; then
    # No arguments: open notes file
    ${EDITOR:-vim} "${note_file}"
  else
    # With arguments: append to notes file with timestamp
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >> "${note_file}"
    echo "Note added to ${note_file}"
  fi
}

# ============================================================================
# Personal Environment Variables
# ============================================================================

# Add any personal environment variables here
