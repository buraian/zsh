# Universal Zsh Configuration

A modular, portable zsh configuration system that works seamlessly on both local machines and remote servers. Built on Oh-My-Zsh with support for OS-specific, hostname-specific, environment-based, and private configurations.

## Features

- **Oh-My-Zsh Integration**: Keeps Oh-My-Zsh as the foundation with full theme and plugin support
- **OS-Specific Configs**: Separate configurations for macOS and Linux
- **Environment-Based**: Different configs for personal, work, development, and production
- **Hostname-Specific**: Per-machine customizations
- **Private Configs**: Git-ignored private settings for secrets and machine-local configs
- **Auto-Install**: One-command setup with automatic backup and migration
- **Universal**: Works on local machines and remote servers via SSH
- **Modular**: Easy to maintain, extend, and customize

## Quick Start

### Installation

```bash
# Clone this repository (if not already here)
git clone <your-repo-url> ~/.config/zsh

# Run the install script
cd ~/.config/zsh
./install.sh

# Restart your shell or source the new config
source ~/.zshrc
```

The install script will:
- Backup your existing `.zshrc`, `.zshenv`, and `.zprofile`
- Create symlinks from your home directory to this config
- Set up private and host-specific configurations
- Verify the installation

### For Subsequent Machines

Same installation process on every machine:
```bash
git clone <your-repo-url> ~/.config/zsh
cd ~/.config/zsh
./install.sh
```

## Directory Structure

```
~/.config/zsh/
├── .zshrc                    # Main entry point (symlinked to ~/.zshrc)
├── .zshenv                   # Environment setup (symlinked to ~/.zshenv)
├── .zprofile                 # Login shell setup (symlinked to ~/.zprofile)
├── .gitignore               # Git configuration
├── README.md                # This file
├── install.sh               # Installation script
│
├── core/                    # Core configuration (loaded for everyone)
│   ├── init.zsh            # Bootstrap and initialization
│   ├── oh-my-zsh.zsh       # Oh-My-Zsh configuration
│   ├── aliases.zsh         # Shared aliases
│   ├── functions.zsh       # Shared functions
│   ├── exports.zsh         # Environment variables
│   ├── completion.zsh      # Completion settings
│   └── keybindings.zsh     # Key bindings
│
├── functions/               # Helper functions
│   ├── loader.zsh          # Configuration loading logic
│   ├── detection.zsh       # Environment detection
│   └── helpers.zsh         # Utility functions
│
├── os/                      # OS-specific configs
│   ├── darwin.zsh          # macOS (Homebrew, fnm, apps)
│   └── linux.zsh           # Linux (package managers, tools)
│
├── environments/            # Environment-based configs
│   ├── personal.zsh        # Personal machines
│   ├── work.zsh            # Work machines
│   ├── development.zsh     # Development environments
│   └── production.zsh      # Production servers
│
├── hosts/                   # Hostname-specific configs
│   └── $(hostname).zsh     # Created per machine
│
├── private/                 # Private configs (gitignored)
│   ├── local.zsh           # Machine-local settings
│   ├── secrets.zsh         # API keys, tokens
│   └── README.md           # Documentation
│
├── plugins/                 # Custom zsh plugins
├── themes/                  # Custom zsh themes
└── cache/                   # Runtime cache (gitignored)
```

## How It Works

### Loading Order

Configurations are loaded in this cascading order (later configs can override earlier ones):

1. **Core Init** (`core/init.zsh`) - Bootstrap, load helpers, detect environment
2. **Oh-My-Zsh** (`core/oh-my-zsh.zsh`) - Load Oh-My-Zsh framework
3. **OS-Specific** (`os/darwin.zsh` or `os/linux.zsh`) - OS-dependent settings
4. **Environment** (`environments/{personal,work,dev,prod}.zsh`) - Environment-specific
5. **Hostname** (`hosts/$(hostname).zsh`) - Machine-specific customizations
6. **Core Components** (`core/{aliases,functions,completion,keybindings}.zsh`)
7. **Private** (`private/{local,secrets}.zsh`) - Private overrides (highest priority)

### Environment Detection

The system automatically detects your environment:

- **Personal**: Default for non-SSH local machines
- **Work**: Hostname contains `-work-` or `-corp-`
- **Development**: Hostname contains `-dev-`
- **Production**: SSH sessions (auto-detected)

Override by setting `ZSH_ENVIRONMENT` in `private/local.zsh`.

## Usage

### Common Commands

```bash
# Show which config files are loaded
zsh-debug

# Reload configuration
reload

# Edit configuration
zsh-edit

# Show system info
sysinfo

# Update configuration from git
zsh-update
```

### Customization

#### Per-Machine Settings

Edit the private/local.zsh file (not tracked in git):
```bash
vim ~/.config/zsh/private/local.zsh
```

Examples:
```zsh
# Override environment detection
export ZSH_ENVIRONMENT="work"

# Custom PATH
export PATH="/custom/bin:${PATH}"

# Override editor
export EDITOR="code --wait"

# Machine-specific aliases
alias myserver='ssh user@server.com'
```

#### Per-Host Settings

Edit the host-specific file (tracked in git):
```bash
vim ~/.config/zsh/hosts/$(hostname | cut -d. -f1).zsh
```

Use for settings that should be synced across reinstalls of the same machine.

#### API Keys and Secrets

Create `private/secrets.zsh` for sensitive data (not tracked in git):
```bash
vim ~/.config/zsh/private/secrets.zsh
```

Example:
```zsh
export OPENAI_API_KEY="sk-..."
export GITHUB_TOKEN="ghp_..."
export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."
```

#### Adding Shared Aliases

Edit `core/aliases.zsh` for aliases shared across all machines:
```bash
vim ~/.config/zsh/core/aliases.zsh
```

#### Adding Shared Functions

Edit `core/functions.zsh` for functions shared across all machines:
```bash
vim ~/.config/zsh/core/functions.zsh
```

## Git Workflow

### Initial Setup

```bash
cd ~/.config/zsh
git init
git add .
git commit -m "Initial zsh configuration"
git remote add origin <your-repo-url>
git push -u origin main
```

### Updating Configuration

```bash
cd ~/.config/zsh
git pull                    # Pull latest changes
source ~/.zshrc             # Reload configuration
```

Or use the built-in command:
```bash
zsh-update
```

### Making Changes

```bash
cd ~/.config/zsh
# Edit files...
git add .
git commit -m "Update configuration"
git push
```

### What's Tracked vs Not Tracked

**Tracked in Git** (shared across machines):
- Core configurations
- OS-specific configs
- Environment configs
- Host-specific configs
- Shared aliases and functions
- Install script and documentation

**NOT Tracked** (machine-local):
- `private/*.zsh` (except README.md)
- `cache/` directory
- `.zcompdump*` files
- `.DS_Store` and other OS files

## Advanced Usage

### Multiple Environments on Same Machine

You can switch environments by setting `ZSH_ENVIRONMENT`:

```bash
# In private/local.zsh
export ZSH_ENVIRONMENT="work"  # or personal, development, production

# Then reload
source ~/.zshrc
```

### Custom Oh-My-Zsh Theme

Override the theme per-machine:

```bash
# In private/local.zsh
export ZSH_CUSTOM_THEME="robbyrussell"
```

### Adding Oh-My-Zsh Plugins

Edit `core/oh-my-zsh.zsh` to add plugins for all machines:
```zsh
plugins=(
  git
  docker
  kubectl
  # Add more...
)
```

Or add plugins per-environment in `environments/*.zsh`:
```zsh
# In environments/development.zsh
plugins+=(docker docker-compose npm)
```

### Performance Optimization

If startup is slow, profile it:
```bash
zsh -xv 2>&1 | ts -i "%.s" > /tmp/zsh-profile.log
```

Then check which files are slow to load.

## Install Script Options

```bash
# Interactive install (default)
./install.sh

# Non-interactive (for automation)
./install.sh --auto

# Uninstall (restore backups)
./install.sh --uninstall
```

## Troubleshooting

### Configuration Not Loading

1. Check if symlinks are correct:
   ```bash
   ls -la ~/.zshrc ~/.zshenv ~/.zprofile
   ```

2. Check for errors:
   ```bash
   zsh -c 'source ~/.zshrc'
   ```

3. Use debug command:
   ```bash
   zsh-debug
   ```

### Oh-My-Zsh Not Found

Install Oh-My-Zsh:
```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

### Restore Previous Configuration

If something goes wrong:
```bash
# Find your backup
ls -ldt ~/.zsh_backup_* | head -1

# Run the restore script
~/.zsh_backup_TIMESTAMP/restore.sh
```

### Wrong Environment Detected

Override in `private/local.zsh`:
```zsh
export ZSH_ENVIRONMENT="personal"  # Force specific environment
```

## Examples

### Example: Setting Up a New Work Machine

```bash
# 1. Clone configuration
git clone <your-repo> ~/.config/zsh
cd ~/.config/zsh

# 2. Install
./install.sh

# 3. Set work environment
echo 'export ZSH_ENVIRONMENT="work"' >> private/local.zsh

# 4. Add work-specific settings
vim hosts/$(hostname | cut -d. -f1).zsh

# 5. Restart shell
exec zsh
```

### Example: Setting Up a Remote Server

```bash
# SSH into server
ssh user@server

# Clone configuration
git clone <your-repo> ~/.config/zsh
cd ~/.config/zsh

# Install (auto-detects SSH/production)
./install.sh --auto

# Verify
zsh-debug
```

## Migration from Existing Setup

The install script automatically:
1. Backs up your current `.zshrc`, `.zshenv`, `.zprofile`
2. Migrates your Oh-My-Zsh settings
3. Preserves your Oh-My-Zsh installation
4. Creates a restore script in case you want to revert

Your original files are backed up to `~/.zsh_backup_TIMESTAMP/`.

## Contributing

When contributing to this configuration:

1. Test changes thoroughly
2. Document new features in this README
3. Keep configurations modular and organized
4. Never commit secrets or private data
5. Use clear, descriptive commit messages

## Tips

- Use `zsh-debug` to see which configs are loading
- Keep `private/local.zsh` for machine-specific settings
- Put secrets in `private/secrets.zsh` (never committed)
- Use environment configs for shared environment settings
- Use host configs for machine-specific shared settings
- Regularly update from git: `zsh-update`

## License

This configuration is free to use and modify for personal and commercial use.

## Support

For issues or questions:
1. Check this README
2. Run `zsh-debug` to see what's loading
3. Check `private/README.md` for private config examples
4. Review backup at `~/.zsh_backup_TIMESTAMP/`
