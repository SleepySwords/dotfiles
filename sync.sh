#! /usr/bin/env fish

set dot_configs "borders" "nvim" "fish" "karabiner" "kitty" "sketchybar" "skhd" "yabai" "starship.toml" "starship-tmux.toml" "zsh" "git" "zathura" "aerospace" "scripts" "tmux"
set home ".clangd"
set application_support_config "lazygit" "com.mitchellh.ghostty"

for source in "$HOME/.config/"$dot_configs \
         "$HOME/Library/Application Support/"$application_support_configs \
         "$HOME/"$home_configs
    if test -L "$source"
        continue
    end
    rsync -rptL --delete -- "$source" ./
end

chmod -R +rw .
