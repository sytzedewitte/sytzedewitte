# dotfiles

Personal scripts and shell setup. Everything in `bin/` gets symlinked into `~/.local/bin`.

## Install

```bash
git clone https://github.com/sytzedewitte/sytzedewitte.git
./sytzedewitte/dotfiles/install.sh
source ~/.zshrc
```

## Scripts

### `simulator-screenshot` (alias `ss`)

Screenshot of a booted iOS Simulator, saved with device, OS and timestamp so nothing gets overwritten.

```
ss                 screenshot every booted device
ss "iphone 17"     only the device whose name contains this
ss -l              list booted devices
```

Output:

```
📱 iPhone 17 Pro (iOS26.5)
📸 /Users/you/Desktop/simulator-screenshots/iPhone17Pro-iOS26.5_2026-09-21_13-00-12.png
📁 /Users/you/Desktop/simulator-screenshots
```

Screenshots go to `~/Desktop/simulator-screenshots` by default. Set `SIMULATOR_SCREENSHOT_DIR` to change that.
