#!/usr/bin/env zsh
# Purpose: Login shell initialization - sourced for login shells only
# Loaded: Second, for login shells (before .zshrc)
# Typically used for: PATH setup, environment variables for GUI apps

# Configuration directory should be set by .zshenv
# If not set, fall back to default
export ZSH_CONFIG="${ZSH_CONFIG:-${HOME}/.config/zsh}"

# Early PATH setup can go here if needed
# (Most PATH setup should go in OS-specific configs)

# macOS-specific: This file is sourced on login shells
# Login shells include: terminal app launch, SSH sessions
