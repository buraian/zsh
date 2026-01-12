#!/usr/bin/env zsh
# Purpose: Environment detection functions
# Loaded: By core/init.zsh during bootstrap

# Detect operating system from $OSTYPE
detect_os() {
  case "${OSTYPE}" in
    darwin*)
      ZSH_OS_TYPE="darwin"
      ;;
    linux*)
      ZSH_OS_TYPE="linux"
      ;;
    *)
      ZSH_OS_TYPE="unknown"
      ;;
  esac
}

# Normalize hostname for config file matching
detect_hostname() {
  # Get hostname and normalize
  ZSH_HOSTNAME="${HOST}"

  # Strip domain suffixes for cleaner matching (e.g., "macbook.local" -> "macbook")
  ZSH_HOSTNAME="${ZSH_HOSTNAME%%.*}"
}

# Detect environment (personal/work/development/production)
detect_environment() {
  # Check for explicit override (highest priority)
  if [[ -n "${ZSH_ENVIRONMENT}" ]]; then
    return 0
  fi

  # Check if we're in SSH session (likely server/production)
  if [[ -n "${SSH_CONNECTION}" ]] || [[ -n "${SSH_CLIENT}" ]]; then
    ZSH_ENVIRONMENT="production"
    return 0
  fi

  # Check hostname patterns to determine environment
  case "${ZSH_HOSTNAME}" in
    *-work-*|*-corp-*)
      ZSH_ENVIRONMENT="work"
      ;;
    *-dev-*)
      ZSH_ENVIRONMENT="development"
      ;;
    *)
      # Default to personal for local, non-SSH sessions
      ZSH_ENVIRONMENT="personal"
      ;;
  esac
}
