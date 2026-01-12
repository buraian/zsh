#!/usr/bin/env zsh
# Purpose: Custom key bindings
# Loaded: By .zshrc after modular configs
# Dependencies: core/init.zsh

# Note: Oh-My-Zsh already sets up many key bindings, but these are additional tweaks

# ============================================================================
# Key Binding Mode
# ============================================================================

# Use emacs key bindings (default)
# To use vim key bindings instead, uncomment:
# bindkey -v

# ============================================================================
# Navigation
# ============================================================================

# Ctrl-Left and Ctrl-Right to move by words
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# Alt-Left and Alt-Right to move by words (alternative)
bindkey "^[[1;3C" forward-word
bindkey "^[[1;3D" backward-word

# Home and End keys
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line

# ============================================================================
# Editing
# ============================================================================

# Ctrl-Backspace to delete word backwards
bindkey '^H' backward-kill-word

# Ctrl-Delete to delete word forwards
bindkey '^[[3;5~' kill-word

# ============================================================================
# History Navigation
# ============================================================================

# Up and Down arrows for history search
bindkey "^[[A" history-beginning-search-backward
bindkey "^[[B" history-beginning-search-forward

# Ctrl-R for history search (usually already bound by Oh-My-Zsh)
bindkey "^R" history-incremental-search-backward

# ============================================================================
# Misc
# ============================================================================

# Ctrl-U to delete from cursor to beginning of line
bindkey "^U" backward-kill-line

# Ctrl-K to delete from cursor to end of line (usually default)
bindkey "^K" kill-line

# Ctrl-W to delete word backwards
bindkey "^W" backward-kill-word

# Ctrl-Y to paste (yank) last killed text
bindkey "^Y" yank

# ============================================================================
# Custom Functions
# ============================================================================

# Ctrl-Space to accept autosuggestion (if using zsh-autosuggestions plugin)
# bindkey '^ ' autosuggest-accept

# Alt-C to cd into selected directory (if using fzf)
# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
