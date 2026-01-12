#!/usr/bin/env zsh
# Purpose: Zsh completion settings
# Loaded: By .zshrc after modular configs
# Dependencies: core/init.zsh

# Note: Oh-My-Zsh already sets up completion, but these are additional tweaks

# ============================================================================
# Completion Options
# ============================================================================

# Enable case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Use menu selection for completion
zstyle ':completion:*' menu select

# Group completions by category
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%B%d%b'

# Show colors in completion
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}

# Complete . and .. special directories
zstyle ':completion:*' special-dirs true

# Cache completions
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${ZSH_CONFIG}/cache/zcompcache"

# Process completions
zstyle ':completion:*:*:*:*:processes' command "ps -u $USER -o pid,user,comm -w -w"
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'

# Ignore completion for commands we don't have
zstyle ':completion:*:functions' ignored-patterns '_*'

# Don't complete uninteresting users
zstyle ':completion:*:*:*:users' ignored-patterns \
        adm amanda apache at avahi avahi-autoipd beaglidx bin cacti canna \
        clamav daemon dbus distcache dnsmasq dovecot fax ftp games gdm \
        gkrellmd gopher hacluster haldaemon halt hsqldb ident junkbust kdm \
        ldap lp mail mailman mailnull man messagebus  mldonkey mysql nagios \
        named netdump news nfsnobody nobody nscd ntp nut nx obsrun openvpn \
        operator pcap polkitd postfix postgres privoxy pulse pvm quagga radvd \
        rpc rpcuser rpm rtkit scard shutdown squid sshd statd svn sync tftp \
        usbmux uucp vcsa wwwrun xfs '_*'

# ============================================================================
# Command-Specific Completions
# ============================================================================

# SSH/SCP/SFTP hostname completion from known_hosts and ssh config
if [[ -f ~/.ssh/known_hosts ]]; then
  zstyle ':completion:*:ssh:*' hosts $(awk '{print $1}' ~/.ssh/known_hosts | cut -d, -f1)
  zstyle ':completion:*:scp:*' hosts $(awk '{print $1}' ~/.ssh/known_hosts | cut -d, -f1)
  zstyle ':completion:*:sftp:*' hosts $(awk '{print $1}' ~/.ssh/known_hosts | cut -d, -f1)
fi

if [[ -f ~/.ssh/config ]]; then
  zstyle ':completion:*:ssh:*' hosts $(awk '/^Host/ {print $2}' ~/.ssh/config | grep -v '*')
  zstyle ':completion:*:scp:*' hosts $(awk '/^Host/ {print $2}' ~/.ssh/config | grep -v '*')
  zstyle ':completion:*:sftp:*' hosts $(awk '/^Host/ {print $2}' ~/.ssh/config | grep -v '*')
fi

# ============================================================================
# Completion Performance
# ============================================================================

# Speedup path completion
zstyle ':completion:*' accept-exact '*(N)'

# Reduce latency for completion
zstyle ':completion:*' accept-exact-dirs true
