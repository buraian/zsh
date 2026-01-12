#!/usr/bin/env zsh
# Purpose: Work environment configuration
# Loaded: When ZSH_ENVIRONMENT=work
# Dependencies: core/init.zsh

# ============================================================================
# Work Git Configuration
# ============================================================================

# Set work git email (override if needed in private/work-private.zsh)
# git config --global user.email "your-work@company.com"

# ============================================================================
# Work Projects
# ============================================================================

# Work projects directory
export WORK_DIR="${HOME}/work"

# Aliases for quick navigation to work projects
if [[ -d "${WORK_DIR}" ]]; then
  alias work='cd ${WORK_DIR}'
fi

# ============================================================================
# Work-Specific Tools and Plugins
# ============================================================================

# Enable work-related Oh-My-Zsh plugins
# plugins+=(aws gcloud terraform kubectl)

# ============================================================================
# Work Aliases
# ============================================================================

# VPN shortcuts (customize for your company's VPN)
# alias vpn-connect='sudo openvpn --config ~/work/vpn/config.ovpn'

# Company-specific shortcuts
# alias jira='open https://company.atlassian.net'
# alias wiki='open https://wiki.company.com'

# ============================================================================
# Work Functions
# ============================================================================

# Example: Check if VPN is connected
check-vpn() {
  if pgrep -x "openvpn" > /dev/null; then
    echo "VPN is connected"
  else
    echo "VPN is NOT connected"
  fi
}

# ============================================================================
# Work Environment Variables
# ============================================================================

# Company-specific environment variables
# export COMPANY_ENV="production"

# ============================================================================
# Work Notifications
# ============================================================================

# Display reminder if VPN should be connected
# if ! pgrep -x "openvpn" > /dev/null 2>&1; then
#   echo "⚠️  Reminder: VPN is not connected"
# fi
