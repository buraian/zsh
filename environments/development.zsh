#!/usr/bin/env zsh
# Purpose: Development environment configuration
# Loaded: When ZSH_ENVIRONMENT=development
# Dependencies: core/init.zsh

# ============================================================================
# Development-Specific Settings
# ============================================================================

# Enable verbose output for debugging
# set -x  # Uncomment to enable

# ============================================================================
# Development Tools
# ============================================================================

# Enable additional development plugins
# plugins+=(docker docker-compose npm yarn git-flow)

# ============================================================================
# Development Aliases
# ============================================================================

# Docker shortcuts
alias d='docker'
alias dc='docker-compose'
alias dps='docker ps'
alias di='docker images'
alias dex='docker exec -it'

# Git aliases for development workflow
alias gs='git status'
alias gd='git diff'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gb='git branch'
alias gco='git checkout'

# Testing shortcuts
alias test='npm test'
alias test-watch='npm test -- --watch'

# Development server shortcuts
alias serve='python3 -m http.server'
alias serve-php='php -S localhost:8000'

# ============================================================================
# Development Functions
# ============================================================================

# Create and activate Python virtual environment
mkv() {
  local venv_name="${1:-.venv}"
  python3 -m venv "${venv_name}"
  source "${venv_name}/bin/activate"
}

# Quick project setup
init-project() {
  local project_name="${1:-new-project}"
  mkdir -p "${project_name}"
  cd "${project_name}"
  git init
  echo "# ${project_name}" > README.md
  echo "Initialized project: ${project_name}"
}

# ============================================================================
# Development Environment Variables
# ============================================================================

# Enable development mode for various tools
export NODE_ENV="development"
export DEBUG="*"  # Enable debug output (adjust as needed)

# ============================================================================
# Development PATH
# ============================================================================

# Add local development binaries
add_to_path "./node_modules/.bin"
add_to_path "./vendor/bin"
