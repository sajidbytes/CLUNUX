source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting to disable fastfetch
function fish_greeting
end

# opencode
fish_add_path /home/bub/.opencode/bin
# Set Neovim as your default editor
set -gx EDITOR nvim
set -gx VISUAL nvim

# Redirect old Vim/Vi commands to Neovim
alias vim="nvim"
alias vi="nvim"
set -gx ANDROID_HOME ~/Android/Sdk
set -gx ANDROID_NDK_HOME ~/Android/Sdk/ndk/25.2.9519653
set -gx PATH $ANDROID_HOME/cmdline-tools/latest/bin $ANDROID_HOME/platform-tools $PATH
set -gx ANDROID_HOME ~/Android/Sdk
set -gx ANDROID_NDK_HOME ~/Android/Sdk/ndk/25.2.9519653
set -gx PATH $ANDROID_HOME/cmdline-tools/latest/bin $ANDROID_HOME/platform-tools $PATH
setxkbmap -option caps:escape
