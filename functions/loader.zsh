#!/usr/bin/env zsh
# Purpose: Configuration loading functions
# Loaded: By core/init.zsh during bootstrap

# Load a required config file (error if missing)
load_config() {
  local config_file="${1}"

  if [[ -f "${config_file}" ]]; then
    source "${config_file}"
  else
    echo "ERROR: Required config file not found: ${config_file}" >&2
    return 1
  fi
}

# Load an optional config file (silent if missing)
load_optional_config() {
  local config_file="${1}"
  [[ -f "${config_file}" ]] && source "${config_file}"
}

# Main loading orchestration - loads modular configurations in order
zsh_load_configs() {
  # Load OS-specific configuration
  case "${ZSH_OS_TYPE}" in
    darwin)
      load_optional_config "${ZSH_CONFIG}/os/darwin.zsh"
      ;;
    linux)
      load_optional_config "${ZSH_CONFIG}/os/linux.zsh"
      ;;
    *)
      echo "Warning: Unknown OS type: ${ZSH_OS_TYPE}" >&2
      ;;
  esac

  # Load environment-specific configuration
  load_optional_config "${ZSH_CONFIG}/environments/${ZSH_ENVIRONMENT}.zsh"

  # Load hostname-specific configuration
  load_optional_config "${ZSH_CONFIG}/hosts/${ZSH_HOSTNAME}.zsh"

  # Load private environment-specific config
  load_optional_config "${ZSH_CONFIG}/private/${ZSH_ENVIRONMENT}-private.zsh"
}
