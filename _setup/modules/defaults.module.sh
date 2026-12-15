# Configure OS defaults
# docs: https://macos-defaults.com
# github: https://github.com/yannbertrand/macos-defaults

say "Configuring macOS"

# Dock
## Set dock position
defaults write com.apple.dock "orientation" -string "left"
## Set dock icon size
defaults write com.apple.dock "tilesize" -int "36"
## Set dock auto hide
defaults write com.apple.dock "autohide" -bool "true"
## Hide recently used apps
defaults write com.apple.dock "show-recents" -bool "false"
## Minimize animation effect
defaults write com.apple.dock "mineffect" -string "scale"
## Minimize to app icon
defaults write com.apple.dock "minimize-to-application" -bool "true"
## Restart dock to apply changes
killall Dock

# Safari
## Show full URL
defaults write com.apple.Safari "ShowFullURLInSmartSearchField" -bool "true"
## Restart safari to apply changes
killall Safari

# Finder
## Show extensions
defaults write NSGlobalDomain "AppleShowAllExtensions" -bool "true"
## Show hidden files
defaults write com.apple.finder "AppleShowAllFiles" -bool "true"
## Show path bar
defaults write com.apple.finder "ShowPathbar" -bool "true"
## Keep folders on top
defaults write com.apple.finder "_FXSortFoldersFirst" -bool "true"
## Empty bin items after 30 days
defaults write com.apple.finder "FXRemoveOldTrashItems" -bool "true"
## No warning when changing extension
defaults write com.apple.finder "FXEnableExtensionChangeWarning" -bool "false"
## Save new documents to disk
defaults write NSGlobalDomain "NSDocumentSaveNewDocumentsToCloud" -bool "false"
## Column auto sizing
defaults write com.apple.finder "_FXEnableColumnAutoSizing" -bool "true"
## Status bar
defaults write com.apple.finder "ShowStatusBar" -bool "true"
## Set #HOME as a target for new Finder window
defaults write com.apple.finder "NewWindowTarget" -string "PfHm"
defaults write com.apple.finder "NewWindowTargetPath" -string "file://${HOME}/"
## Hide all icons on desktop
defaults write com.apple.finder "CreateDesktop" -bool "false"
defaults write com.apple.finder "ShowHardDrivesOnDesktop" -bool "false"
defaults write com.apple.finder "ShowExternalHardDrivesOnDesktop" -bool "false"
defaults write com.apple.finder "ShowRemovableMediaOnDesktop" -bool "false"
defaults write com.apple.finder "ShowMountedServersOnDesktop" -bool "false"
## Disable tags
defaults write com.apple.finder "ShowRecentTags" -bool "false"
defaults write com.apple.finder "FXTagsInSidebarSuppressionValue" -bool "true"
# When performing a search, search the current folder by default
defaults write com.apple.finder "FXDefaultSearchScope" -string "SCcf"
# Avoid creating .DS_Store files on network or USB volumes
defaults write com.apple.desktopservices "DSDontWriteNetworkStores" -bool "true"
defaults write com.apple.desktopservices "DSDontWriteUSBStores" -bool "true"
## Restart finder to apply changes
killall Finder

# Keyboard
## Do Nothing on Fn button press
defaults write com.apple.HIToolbox "AppleFnUsageType" -int "0"
## Use F1, F2, etc. as standard function keys
defaults write NSGlobalDomain "com.apple.keyboard.fnState" -bool "true"
## Enable moving focus with Tab and Shift Tab
defaults write NSGlobalDomain "AppleKeyboardUIMode" -int "2"
## Enable moving windows with Ctrl + Cmd pressed
defaults write -g "NSWindowShouldDragOnGesture" -bool "true"

# Mouse and trackpad
## Enable click by tap
defaults write com.apple.AppleMultitouchTrackpad "Clicking" -bool "true"
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad "Clicking" -bool "true"
## Enable dragging without a lock
defaults write com.apple.AppleMultitouchTrackpad "Dragging" -bool "true"
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad "Dragging" -bool "true"
## Enable right click
defaults write com.apple.AppleMultitouchTrackpad "TrackpadRightClick" -bool "true"
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad "TrackpadRightClick" -bool "true"
## Configure two-finger right click
defaults write com.apple.AppleMultitouchTrackpad "TrackpadCornerSecondaryClick" -int "0"
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad "TrackpadCornerSecondaryClick" -int "0"

# Control center
# Show battery percentage
defaults write com.apple.controlcenter "BatteryShowPercentage" -bool "true"
#Disable smart quotes and dashes
defaults write NSGlobalDomain "NSAutomaticQuoteSubstitutionEnabled" -bool "false"
defaults write NSGlobalDomain "NSAutomaticDashSubstitutionEnabled" -bool "false"
## Restart control center to apply changes
killall ControlCenter

# Misc
## Disable Apple intelligence
defaults write com.apple.CloudSubscriptionFeatures.optIn "545129924" -bool "false"
# Disable auto-correct
defaults write NSGlobalDomain "NSAutomaticSpellingCorrectionEnabled" -bool "false"

## Enable firewall in stealth mode
if ! sudo /usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate | grep "enabled" &>/dev/null; then
    sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on
fi

## Enable stealth mode
if ! sudo /usr/libexec/ApplicationFirewall/socketfilterfw --getstealthmode | grep "on" &>/dev/null; then
    sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
fi

## Change HOST name
sudo scutil --set ComputerName "$(get_host_name)"
sudo scutil --set HostName "$(get_host_name)"
sudo scutil --set LocalHostName "$(get_host_name)"

say "OS configuration is finished. Note that some of these changes require a logout/restart to take effect"
