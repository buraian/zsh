# Private Configuration Directory

This directory contains machine-specific and sensitive configurations that should **not** be committed to git.

## Purpose

The `private/` directory is for:
- Machine-local settings that shouldn't be shared
- API keys, tokens, and credentials
- Company-specific or proprietary configurations
- Personal settings you don't want in version control

## Files (all gitignored except this README)

### `local.zsh`
Machine-local settings that apply to this specific computer.

**Use cases:**
- Override environment detection
- Machine-specific paths
- Local tool configurations
- Personal preferences for this machine

**Example:**
```zsh
# Force specific environment
export ZSH_ENVIRONMENT="personal"

# Custom PATH for this machine
export PATH="/opt/custom/bin:${PATH}"

# Machine-specific aliases
alias myserver='ssh user@server.example.com'
```

### `secrets.zsh`
**For:** API keys, tokens, passwords, and other sensitive data
**Warning:** This file is gitignored. Never commit secrets to version control.

```zsh
# API Keys
export OPENAI_API_KEY="sk-..."
export GITHUB_TOKEN="ghp_..."
export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."

# Database credentials (consider using keychain instead)
# export DB_PASSWORD="..."

# Other secrets
# export API_KEY="..."
```

### Example: `private/local.zsh`

```zsh
#!/usr/bin/env zsh
# Private local configuration
# This file is not tracked in git

# Explicitly set environment if auto-detection fails
# export ZSH_ENVIRONMENT="personal"

# Override Oh-My-Zsh theme for this machine
# export ZSH_CUSTOM_THEME="agnoster"

# Machine-specific settings
# export CUSTOM_PATH="/path/to/something/special"

# Override default editor
# export EDITOR="code"
# export VISUAL="code"

# Personal preferences
# export BROWSER="firefox"
```

### Examples

See example files in each directory:
- `hosts/` - Hostname-specific configs
- `environments/` - Environment-specific configs
- `private/` - Private, machine-local settings

## Usage

### Quick Start

After installation:
1. Your shell will automatically load the appropriate configurations
2. Check loaded configs with: `zsh-debug`
3. Edit per-machine settings: `vim ~/.config/zsh/private/local.zsh`
4. Edit per-host settings: `vim ~/.config/zsh/hosts/$(hostname | cut -d. -f1).zsh`

### Common Customizations

**Change environment manually:**
```zsh
# In private/local.zsh
export ZSH_ENVIRONMENT="work"  # or personal, development, production
```

**Override Oh-My-Zsh theme:**
```zsh
# In private/local.zsh
export ZSH_CUSTOM_THEME="robbyrussell"
```

**Add machine-specific aliases:**
```zsh
# In private/local.zsh
alias myproject='cd ~/path/to/project'
```

**Add secrets:**
```zsh
# In private/secrets.zsh
export OPENAI_API_KEY="sk-..."
export AWS_ACCESS_KEY_ID="..."
```

## Directory Structure

```
~/.config/zsh/
├── .zshrc                    # Main entry → symlinked to ~/.zshrc
├── .zshenv                   # Environment setup (symlinked to ~/.zshenv)
├── .zprofile                 # Login shell setup (symlinked to ~/.zprofile)
├── .gitignore               # Git ignore rules
├── README.md                # This file
├── install.sh               # Installation script
├── core/                    # Core configuration
│   ├── init.zsh            # Bootstrap and initialization
│   ├── oh-my-zsh.zsh       # Oh-My-Zsh configuration
│   ├── aliases.zsh         # Shared aliases
│   ├── functions.zsh       # Shared functions
│   ├── exports.zsh         # Environment variables
│   ├── completion.zsh      # Completion settings
│   └── keybindings.zsh     # Key bindings
├── functions/               # Helper functions
│   ├── loader.zsh          # Loading orchestration
│   ├── detection.zsh       # Environment detection
│   └── helpers.zsh         # Utility functions
├── os/                      # OS-specific configs
│   ├── darwin.zsh          # macOS settings
│   └── linux.zsh           # Linux settings
├── hosts/                   # Per-machine configs
│   └── (created per machine)
├── environments/            # Environment configs
│   ├── personal.zsh
│   ├── work.zsh
│   ├── development.zsh
│   └── production.zsh
└── private/                 # Private configs (NOT in git)
    ├── local.zsh            # Machine-local settings
    └── secrets.zsh          # API keys, tokens

## Quick Start

### For New Machines

```bash
# Clone this repository
git clone <your-repo-url> ~/.config/zsh

# Run the install script
cd ~/.config/zsh
./install.sh

# Follow the prompts and restart your shell
```

### For Fresh Setup on This Machine

```bash
cd ~/.config/zsh
./install.sh
```

The install script will:
- Backup your existing `.zshrc`, `.zshenv`, and `.zprofile`
- Create symlinks from your home directory to this config
- Set up private configuration directory
- Create host-specific configuration file
- Migrate your current settings

## Directory Structure

```
~/.config/zsh/
├── .zshrc                    # Main entry point (symlinked to ~/.zshrc)
├── .zshenv                   # Environment setup (symlinked to ~/.zshenv)
├── .zprofile                 # Login shell setup (symlinked to ~/.zprofile)
├── .gitignore               # Git configuration
├── README.md                # This file
├── install.sh               # Installation script
├── core/                    # Core configuration
│   ├── init.zsh            # Bootstrap and initialization
│   ├── oh-my-zsh.zsh       # Oh-My-Zsh configuration
│   ├── aliases.zsh         # Shared aliases
│   ├── functions.zsh       # Shared functions
│   ├── exports.zsh         # Environment variables
│   ├── completion.zsh      # Completion settings
│   └── keybindings.zsh     # Key bindings
├── functions/               # Helper functions
│   ├── loader.zsh          # Configuration loading logic
│   ├── detection.zsh       # Environment detection
│   └── helpers.zsh         # Utility functions
├── os/                      # OS-specific configs
│   ├── darwin.zsh          # macOS
│   └── linux.zsh           # Linux
├── environments/            # Environment-based configs
│   ├── personal.zsh
│   ├── work.zsh
│   ├── development.zsh
│   └── production.zsh
├── hosts/                   # Hostname-specific configs
│   └── (created per machine)
├── private/                 # Private/sensitive (gitignored)
│   ├── local.zsh           # Machine-local settings
│   ├── secrets.zsh         # API keys, tokens
│   └── README.md           # Documentation
└── [other directories...]
```

## Private Directory Files

Files in the `private/` directory are gitignored and never committed to version control. They are for machine-specific, sensitive, or personal settings that should not be shared.

### Available Files

#### `private/local.zsh`
- Machine-local settings that shouldn't be committed
- Created automatically by install script
- Override environment detection, add machine-specific settings

#### `private/secrets.zsh`
- Store API keys, tokens, passwords
- Never committed to git
- Created manually as needed

#### `private/{environment}-private.zsh`
- Environment-specific private settings
- Examples: `private/work-private.zsh`, `private/personal-private.zsh`
- Created manually as needed

## Usage Examples

### Example: Override Environment Detection

If the automatic detection sets the wrong environment, override it in `private/local.zsh`:

```zsh
# Force personal environment on this machine
export ZSH_ENVIRONMENT="personal"
```

### Example: Store API Keys

Create `private/secrets.zsh` to store sensitive data:

```zsh
# API Keys and tokens (never commit this file!)
export OPENAI_API_KEY="sk-..."
export GITHUB_TOKEN="ghp_..."
export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."
```

### Example: Work-Specific Private Settings

Create `private/work-private.zsh` for work-specific private configurations:

```zsh
# Work git email (private)
git config --global user.email "brian@company.com"

# Company VPN credentials path
export VPN_CONFIG="${HOME}/work/vpn/config.ovpn"

# Company-specific environment variables
export COMPANY_API_KEY="..."
```

### Example: Machine-Specific Settings

Use `private/local.zsh` for settings unique to this machine:

```zsh
# Custom PATH for this machine
export PATH="/opt/custom/bin:${PATH}"

# Custom editor on this machine
export EDITOR="code --wait"

# Machine-specific aliases
alias work-server="ssh user@work-server.company.com"
```

## Best Practices

1. **Never commit private/*.zsh files** (already in .gitignore)
2. **Use environment variables for secrets** rather than hardcoding
3. **Document what goes in private configs** with comments
4. **Use machine names in comments** to remember which machine has which setting
5. **Keep work and personal separate** using the environment-specific private files

## Security Note

The private directory is gitignored to prevent accidentally committing sensitive data. However:
- Always double-check before committing
- Consider using a secrets manager for highly sensitive data
- On servers, ensure proper file permissions (chmod 600)
