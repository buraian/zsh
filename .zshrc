#!/usr/bin/env zsh
# Universal Zsh Configuration
# Main entry point for interactive shells

# Set configuration directory
export ZSH_CONFIG="${HOME}/.config/zsh"

# Source core initialization (loads helper functions and detects environment)
source "${ZSH_CONFIG}/core/init.zsh"

# Load Oh-My-Zsh framework
source "${ZSH_CONFIG}/core/oh-my-zsh.zsh"

# Load modular configurations in cascade order:
# OS-specific → Environment-specific → Hostname-specific
zsh_load_configs

# Load additional core components
load_optional_config "${ZSH_CONFIG}/core/aliases.zsh"
load_optional_config "${ZSH_CONFIG}/core/functions.zsh"
load_optional_config "${ZSH_CONFIG}/core/completion.zsh"
load_optional_config "${ZSH_CONFIG}/core/keybindings.zsh"

# Load private configurations last (for overrides)
load_optional_config "${ZSH_CONFIG}/private/local.zsh"
load_optional_config "${ZSH_CONFIG}/private/secrets.zsh"
