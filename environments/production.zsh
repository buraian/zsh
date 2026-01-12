#!/usr/bin/env zsh
# Purpose: Production environment configuration (typically for remote servers)
# Loaded: When ZSH_ENVIRONMENT=production (auto-detected for SSH sessions)
# Dependencies: core/init.zsh

# ============================================================================
# Production Safety Settings
# ============================================================================

# Confirm before dangerous operations
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Prevent accidental file overwrites
setopt noclobber

# ============================================================================
# Production-Specific Aliases
# ============================================================================

# System monitoring
alias mem='free -h'
alias cpu='top -bn1 | head -20'
alias disk='df -h'
alias load='uptime'

# Log monitoring
alias logs='sudo journalctl -f'
alias nginx-logs='sudo tail -f /var/log/nginx/*.log'
alias apache-logs='sudo tail -f /var/log/apache2/*.log'

# Service management
alias restart-nginx='sudo systemctl restart nginx'
alias restart-apache='sudo systemctl restart apache2'
alias status-nginx='sudo systemctl status nginx'

# ============================================================================
# Production Functions
# ============================================================================

# Safely reload web server configuration
reload-web() {
  echo "Testing configuration..."
  if sudo nginx -t 2>/dev/null; then
    echo "Configuration OK. Reloading nginx..."
    sudo systemctl reload nginx
  elif sudo apache2ctl configtest 2>/dev/null; then
    echo "Configuration OK. Reloading apache..."
    sudo systemctl reload apache2
  else
    echo "Configuration test failed. Not reloading."
    return 1
  fi
}

# Show system info on login
show-system-info() {
  echo "=== System Information ==="
  echo "Hostname: $(hostname)"
  echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
  echo "Load Average: $(cat /proc/loadavg 2>/dev/null || uptime | awk -F'load average:' '{print $2}')"
  echo "Memory: $(free -h 2>/dev/null | awk '/^Mem:/ {print $3 "/" $2}')"
  echo "Disk: $(df -h / | awk 'NR==2 {print $3 "/" $2 " (" $5 " used)"}')"
  echo "=========================="
}

# ============================================================================
# Production Environment Variables
# ============================================================================

# Set production mode
export NODE_ENV="production"
export RAILS_ENV="production"

# Disable debug output
unset DEBUG

# ============================================================================
# Production Prompt Customization
# ============================================================================

# Show production warning in prompt (if not using Oh-My-Zsh theme)
# PROMPT="%F{red}[PROD]%f ${PROMPT}"

# ============================================================================
# Production Startup
# ============================================================================

# Display system info on login (only for interactive shells)
if [[ -o interactive ]]; then
  show-system-info
fi

# Reminder about production environment
echo "⚠️  Production environment detected. Be careful with commands."
