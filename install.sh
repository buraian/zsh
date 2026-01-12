#!/usr/bin/env bash
# Universal Zsh Configuration Installer
# Installs the modular zsh configuration with automatic backup and migration

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
ZSH_CONFIG_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="${HOME}"
BACKUP_DIR="${HOME}/.zsh_backup_$(date +%Y%m%d_%H%M%S)"
MODE="${1}"

# Functions
print_header() {
  echo -e "${BLUE}========================================${NC}"
  echo -e "${BLUE}  Universal Zsh Configuration Installer${NC}"
  echo -e "${BLUE}========================================${NC}"
  echo ""
}

print_success() {
  echo -e "${GREEN}✓${NC} $1"
}

print_error() {
  echo -e "${RED}✗${NC} $1"
}

print_warning() {
  echo -e "${YELLOW}⚠${NC}  $1"
}

print_info() {
  echo -e "${BLUE}→${NC} $1"
}

check_prerequisites() {
  print_info "Checking prerequisites..."

  # Check if zsh is installed
  if ! command -v zsh &> /dev/null; then
    print_error "Zsh is not installed"
    echo "Please install zsh first:"
    if [[ "$OSTYPE" == "darwin"* ]]; then
      echo "  brew install zsh"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
      echo "  sudo apt install zsh  # Debian/Ubuntu"
      echo "  sudo dnf install zsh  # Fedora"
      echo "  sudo yum install zsh  # CentOS"
    fi
    exit 1
  fi
  print_success "Zsh is installed: $(zsh --version)"

  # Check if Oh-My-Zsh is installed
  if [[ ! -d "${HOME}/.oh-my-zsh" ]]; then
    print_warning "Oh-My-Zsh is not installed"
    if [[ "${MODE}" != "--auto" ]]; then
      read -p "Would you like to install Oh-My-Zsh now? (y/n) " -n 1 -r
      echo
      if [[ $REPLY =~ ^[Yy]$ ]]; then
        print_info "Installing Oh-My-Zsh..."
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
        print_success "Oh-My-Zsh installed"
      else
        print_warning "Skipping Oh-My-Zsh installation"
        print_info "You can install it later with:"
        echo "  sh -c \"\$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)\""
      fi
    fi
  else
    print_success "Oh-My-Zsh is installed"
  fi
}

backup_existing_configs() {
  print_info "Backing up existing configurations..."

  # Create backup directory
  mkdir -p "${BACKUP_DIR}"

  # Backup existing files
  local backed_up=false
  for file in .zshrc .zshenv .zprofile; do
    if [[ -f "${HOME}/${file}" ]] || [[ -L "${HOME}/${file}" ]]; then
      cp -P "${HOME}/${file}" "${BACKUP_DIR}/${file}" 2>/dev/null || true
      backed_up=true
      print_success "Backed up ~/${file}"
    fi
  done

  if [[ "$backed_up" == "true" ]]; then
    print_success "Backup created at: ${BACKUP_DIR}"

    # Create restore script
    cat > "${BACKUP_DIR}/restore.sh" << 'EOF'
#!/usr/bin/env bash
# Restore script for zsh configuration backup

BACKUP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="${HOME}"

echo "Restoring zsh configuration from backup..."

# Remove symlinks/files
for file in .zshrc .zshenv .zprofile; do
  if [[ -L "${HOME_DIR}/${file}" ]] || [[ -f "${HOME_DIR}/${file}" ]]; then
    rm "${HOME_DIR}/${file}"
    echo "Removed ${HOME_DIR}/${file}"
  fi
done

# Restore backups
for file in .zshrc .zshenv .zprofile; do
  if [[ -f "${BACKUP_DIR}/${file}" ]]; then
    cp "${BACKUP_DIR}/${file}" "${HOME_DIR}/${file}"
    echo "Restored ${HOME_DIR}/${file}"
  fi
done

echo "Restore complete. Please restart your shell."
EOF
    chmod +x "${BACKUP_DIR}/restore.sh"
    print_info "Restore script created: ${BACKUP_DIR}/restore.sh"
  else
    print_info "No existing configurations to backup"
  fi
}

create_symlinks() {
  print_info "Creating symlinks..."

  # Remove existing files/symlinks
  for file in .zshrc .zshenv .zprofile; do
    if [[ -L "${HOME}/${file}" ]] || [[ -f "${HOME}/${file}" ]]; then
      rm "${HOME}/${file}"
    fi
  done

  # Create symlinks
  ln -sf "${ZSH_CONFIG_DIR}/.zshrc" "${HOME}/.zshrc"
  print_success "Created symlink: ~/.zshrc → ${ZSH_CONFIG_DIR}/.zshrc"

  ln -sf "${ZSH_CONFIG_DIR}/.zshenv" "${HOME}/.zshenv"
  print_success "Created symlink: ~/.zshenv → ${ZSH_CONFIG_DIR}/.zshenv"

  ln -sf "${ZSH_CONFIG_DIR}/.zprofile" "${HOME}/.zprofile"
  print_success "Created symlink: ~/.zprofile → ${ZSH_CONFIG_DIR}/.zprofile"
}

create_private_config() {
  print_info "Setting up private configuration..."

  # Create private/local.zsh if it doesn't exist
  if [[ ! -f "${ZSH_CONFIG_DIR}/private/local.zsh" ]]; then
    cat > "${ZSH_CONFIG_DIR}/private/local.zsh" << 'EOF'
#!/usr/bin/env zsh
# Private local configuration
# This file is not tracked in git

# ============================================================================
# Environment Override (if needed)
# ============================================================================

# Explicitly set environment if auto-detection is incorrect
# Uncomment one of these to override:
# export ZSH_ENVIRONMENT="personal"
# export ZSH_ENVIRONMENT="work"
# export ZSH_ENVIRONMENT="development"
# export ZSH_ENVIRONMENT="production"

# ============================================================================
# Oh-My-Zsh Theme Override
# ============================================================================

# Override theme for this machine (defaults set in core/oh-my-zsh.zsh)
# export ZSH_CUSTOM_THEME="robbyrussell"

# ============================================================================
# Machine-Specific Settings
# ============================================================================

# Add custom PATH entries
# export PATH="/custom/path/bin:${PATH}"

# Override default editor
# export EDITOR="code --wait"
# export VISUAL="code --wait"

# ============================================================================
# Machine-Specific Aliases
# ============================================================================

# Add your machine-specific aliases here
# alias myserver='ssh user@server.example.com'

# ============================================================================
# Machine-Specific Functions
# ============================================================================

# Add your machine-specific functions here
EOF
    print_success "Created private/local.zsh"
  else
    print_info "private/local.zsh already exists (not overwriting)"
  fi

  # Remind about secrets.zsh
  if [[ ! -f "${ZSH_CONFIG_DIR}/private/secrets.zsh" ]]; then
    print_info "To store API keys and secrets, create: private/secrets.zsh"
    print_info "See private/README.md for examples"
  fi
}

create_host_config() {
  print_info "Setting up host-specific configuration..."

  # Get hostname (strip domain)
  local hostname=$(hostname | cut -d. -f1)
  local host_config="${ZSH_CONFIG_DIR}/hosts/${hostname}.zsh"

  if [[ ! -f "${host_config}" ]]; then
    cat > "${host_config}" << EOF
#!/usr/bin/env zsh
# Hostname-specific configuration for: ${hostname}
# Loaded: When hostname matches ${hostname}
# Dependencies: core/init.zsh

# ============================================================================
# Host-Specific Settings
# ============================================================================

# Add host-specific configuration here

# Examples:
# - Custom PATH entries for this machine
# - Tool configurations specific to this host
# - Aliases for this machine only
# - Environment variable overrides

# ============================================================================
# Host-Specific Aliases
# ============================================================================

# Add your host-specific aliases here
# alias myproject='cd ~/path/to/project'

# ============================================================================
# Host-Specific Functions
# ============================================================================

# Add your host-specific functions here
EOF
    print_success "Created hosts/${hostname}.zsh"
  else
    print_info "hosts/${hostname}.zsh already exists (not overwriting)"
  fi
}

verify_installation() {
  print_info "Verifying installation..."

  # Test sourcing .zshrc in subshell
  if zsh -c "source ${HOME}/.zshrc" 2>/dev/null; then
    print_success "Configuration loads successfully"
  else
    print_error "Configuration has errors"
    print_info "Try loading manually to see errors:"
    echo "  zsh -c 'source ~/.zshrc'"
    return 1
  fi

  # Check if symlinks are correct
  if [[ "$(readlink ${HOME}/.zshrc)" == "${ZSH_CONFIG_DIR}/.zshrc" ]]; then
    print_success "Symlinks are correct"
  else
    print_error "Symlinks are incorrect"
    return 1
  fi
}

show_summary() {
  echo ""
  echo -e "${GREEN}========================================${NC}"
  echo -e "${GREEN}  Installation Complete!${NC}"
  echo -e "${GREEN}========================================${NC}"
  echo ""
  print_info "Configuration directory: ${ZSH_CONFIG_DIR}"
  print_info "Backup directory: ${BACKUP_DIR}"
  echo ""
  print_info "Next steps:"
  echo "  1. Restart your shell or run: source ~/.zshrc"
  echo "  2. Check loaded configs: zsh-debug"
  echo "  3. Customize per-machine: \$EDITOR ~/.config/zsh/private/local.zsh"
  echo "  4. Add secrets: \$EDITOR ~/.config/zsh/private/secrets.zsh"
  echo ""
  print_info "Useful commands:"
  echo "  zsh-debug    - Show which config files are being loaded"
  echo "  sysinfo      - Show system information"
  echo "  reload       - Reload zsh configuration"
  echo "  zsh-edit     - Edit zsh configuration"
  echo ""
  if [[ -d "${BACKUP_DIR}" ]]; then
    print_warning "Your original configs are backed up at:"
    echo "  ${BACKUP_DIR}"
    print_info "To restore: ${BACKUP_DIR}/restore.sh"
  fi
  echo ""
}

uninstall() {
  print_header
  print_info "Uninstalling zsh configuration..."

  # Find most recent backup
  local latest_backup=$(ls -dt ~/.zsh_backup_* 2>/dev/null | head -1)

  if [[ -z "${latest_backup}" ]]; then
    print_error "No backup found to restore from"
    exit 1
  fi

  print_info "Found backup: ${latest_backup}"

  # Run restore script
  if [[ -f "${latest_backup}/restore.sh" ]]; then
    bash "${latest_backup}/restore.sh"
    print_success "Configuration restored from backup"
  else
    print_error "Restore script not found in backup"
    exit 1
  fi

  print_success "Uninstall complete"
  echo ""
}

main() {
  if [[ "${MODE}" == "--uninstall" ]]; then
    uninstall
    exit 0
  fi

  print_header

  print_info "Installation mode: ${MODE:-interactive}"
  print_info "Config directory: ${ZSH_CONFIG_DIR}"
  echo ""

  # Confirm installation (skip in auto mode)
  if [[ "${MODE}" != "--auto" ]]; then
    echo "This script will:"
    echo "  - Backup your existing zsh configuration"
    echo "  - Create symlinks from ~/ to ${ZSH_CONFIG_DIR}"
    echo "  - Set up private and host-specific configs"
    echo ""
    read -p "Continue with installation? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      print_info "Installation cancelled"
      exit 0
    fi
    echo ""
  fi

  # Run installation steps
  check_prerequisites
  echo ""

  backup_existing_configs
  echo ""

  create_symlinks
  echo ""

  create_private_config
  echo ""

  create_host_config
  echo ""

  verify_installation
  echo ""

  show_summary
}

# Run main function
main
