# Private Configuration Directory

This directory is for managing **environment-specific settings** in WezTerm configuration.

## Overview

You can write settings that are not shared between individual environments, separate from the shared settings across each environment through `wezterm/lua/common`. The settings under this directory are optional and can be used as needed.

## Usage

### Initial Setup

1. Copy `init_template.lua` to `init.lua` to start using
2. Add environment-specific settings as needed

### Obsidian Integration

For Obsidian-specific keybindings and hooks:

1. Copy `bindings_template.lua` to `bindings.lua` for custom keybindings
2. Copy `hook_template.lua` to `hook.lua` for custom hooks
3. Configure your Obsidian vault path and other settings in these files

## Notes

- This directory is not managed by Git (already registered in .gitignore)
- Write only environment-specific settings here; shared settings should be placed in `wezterm/lua/common`
