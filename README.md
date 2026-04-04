# wezterm-config
A repository for WezTerm config files

## Setup
### WezTerm
1. Install WezTerm

2. Run following commands
```bash
chmod +x init_wezterm.sh
./init_wezterm.sh
```

### HotKey
#### Mac
1. Install Hammerspoon

2. Run following commands
```bash
chmod +x init_hammerspoon.sh
./init_hammerspoon.sh
```

3. Enable Launch at Login
    - Open System Settings
    - Go to General > Login Items & Extensions
    - Click the `+` button under Open at Login
    - Select Hammerspoon from the Applications folder and click Add

4. Grant Accessibility Permission
    - Hammerspoon uses the Accessibility API to hide WezTerm, so this permission is required
    - Open System Settings > Privacy & Security > Accessibility
    - Turn on the toggle for Hammerspoon
