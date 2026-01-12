#!/usr/bin/env zsh
# Purpose: Utility helper functions
# Loaded: By core/init.zsh during bootstrap

# Check if a command exists
command_exists() {
  command -v "$1" &> /dev/null
}

# Add a directory to PATH if it exists and isn't already in PATH
add_to_path() {
  local dir="$1"

  if [[ -d "${dir}" ]] && [[ ":${PATH}:" != *":${dir}:"* ]]; then
    export PATH="${dir}:${PATH}"
  fi
}

# Add a directory to PATH at the end if it exists and isn't already in PATH
append_to_path() {
  local dir="$1"

  if [[ -d "${dir}" ]] && [[ ":${PATH}:" != *":${dir}:"* ]]; then
    export PATH="${PATH}:${dir}"
  fi
}

# Source a file if it exists
safe_source() {
  [[ -f "$1" ]] && source "$1"
}
