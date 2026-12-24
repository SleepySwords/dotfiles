#! /usr/bin/env fish

set dot_configs "borders" "nvim" "fish" "karabiner" "kitty" "sketchybar" "skhd" "yabai" "starship.toml" "zsh" "git" "zathura" "aerospace" "scripts"
set home ".clangd"
set application_support_config "lazygit" "com.mitchellh.ghostty"
for config in $dot_configs
    rm -rf $config
    cp -rL ~/.config/$config .
end
for config in $application_support_config
    rm -rf $config
    cp -rL ~/Library/Application\ Support/$config .
end
for config in $home
    rm -rf $config
    cp -rL ~/$config .
end

chmod -R +rw .
