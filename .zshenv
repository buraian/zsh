#!/usr/bin/env zsh
# Purpose: Environment setup - sourced for all shells (interactive, non-interactive, scripts)
# Loaded: First, always

# Set configuration directory
export ZSH_CONFIG="${HOME}/.config/zsh"

# Essential environment variables that all shells need
# (Keep this minimal - heavy initialization goes in .zshrc)

# Respect user's explicit environment override if already set
# This allows setting ZSH_ENVIRONMENT before shell starts
# export ZSH_ENVIRONMENT="${ZSH_ENVIRONMENT}"
