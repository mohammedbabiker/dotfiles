#!/usr/bin/env bash
# MacOS setup. Safe to re-run.
set -euo pipefail

[[ "$(uname)" == "Darwin" ]] || { echo "This script is for macOS only." >&2; exit 1; }

# Close System Settings so it doesn't overwrite changes
osascript -e 'tell application "System Settings" to quit' || true

# --- Trackpad & Keyboard ---
# Tap-to-click: built-in trackpad, Bluetooth trackpad, and login screen
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Fast key repeat
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 30
# Repeat a held key instead of showing the accent menu
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Disable auto-correct and smart quotes/dashes
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

# --- Finder ---
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# --- Dock & Screenshots ---
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
# Instant show/hide animation
defaults write com.apple.dock autohide-time-modifier -int 0
# Hide the "recent apps" section
defaults write com.apple.dock show-recents -bool false

mkdir -p "${HOME}/Downloads/screenshot"
defaults write com.apple.screencapture location -string "${HOME}/Downloads/screenshot"

# No window shadow, save as JPG
defaults write com.apple.screencapture disable-shadow -bool true
defaults write com.apple.screencapture type -string jpg

# --- Extras ---
# Finder: status bar, list view, search the current folder
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv
defaults write com.apple.finder FXDefaultSearchScope -string SCcf
# No .DS_Store files on network or USB drives
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true
# Expanded save dialogs
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
# No automatic capitals or double-space period
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# --- VS Code ---
# true = holding a key shows accents; false = the key repeats (better for Vim)
defaults write com.microsoft.VSCode ApplePressAndHoldEnabled -bool false

# Restart affected apps (ignore any that aren't running)
for app in Finder Dock SystemUIServer; do
  killall "$app" 2>/dev/null || true
done

echo "macOS defaults applied. Log out and back in for keyboard and trackpad changes."
