#!/usr/bin/env zsh
# Purpose: Core initialization and bootstrap
# Loaded: First by .zshrc before Oh-My-Zsh
# Dependencies: None

# Load helper functions first
source "${ZSH_CONFIG}/functions/loader.zsh"
source "${ZSH_CONFIG}/functions/detection.zsh"
source "${ZSH_CONFIG}/functions/helpers.zsh"

# Detect environment variables
detect_os
detect_hostname
detect_environment

# Export detected variables for use in other configs
export ZSH_OS_TYPE="${ZSH_OS_TYPE}"
export ZSH_HOSTNAME="${ZSH_HOSTNAME}"
export ZSH_ENVIRONMENT="${ZSH_ENVIRONMENT:-personal}"

# Load core exports early (before Oh-My-Zsh)
load_optional_config "${ZSH_CONFIG}/core/exports.zsh"
