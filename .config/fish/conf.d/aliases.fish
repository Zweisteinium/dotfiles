# Auto-generated from ~/.config/shell/.aliases - do not edit.
# Run ~/.config/fish/convert_shell_config.fish to regenerate.

# Aliases shared by zsh and fish, translated by convert_shell_config.fish.
# Keep every body parseable by both shells: no bash subshells, and write a
# literal $ as \$ so fish does not read it as the start of a variable.
# To limit a line to some machines, prefix it with `[ test ] && ` or
# `command -v tool >/dev/null && `; both shells understand these.

# Listing (eza replaces the abandoned exa)
command -v eza >/dev/null && alias ls='eza -al --color=always --group-directories-first --icons=auto'  # preferred listing
command -v eza >/dev/null && alias la='eza -a --color=always --group-directories-first --icons=auto'  # all files and dirs
command -v eza >/dev/null && alias ll='eza -l --color=always --group-directories-first --icons=auto'  # long format
command -v eza >/dev/null && alias lt='eza -aT --color=always --group-directories-first --icons=auto'  # tree listing
command -v eza >/dev/null && alias l.='eza -d --color=always --group-directories-first --icons=auto .*'  # only dotfiles

# Modern CLI tool overrides
command -v bat >/dev/null && alias cat='bat --style=plain'  # syntax-highlighted cat

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

# Core utilities & defaults
alias ff='fastfetch'
alias hw='hwinfo --short'
alias wget='wget -c'
alias grep='grep --color=auto'

# Archives
alias tarnow='tar -acf'
alias untar='tar -xvf'

# Systemd, logging & audio
alias jctl='journalctl -p 3 -xb'
alias failed='systemctl --failed'
alias userfailed='systemctl --user --failed'
alias fixaudio='systemctl --user restart pipewire.socket pipewire wireplumber'

# Config editors
alias ac='$EDITOR ~/.config/shell/.aliases'
alias ec='$EDITOR ~/.config/shell/.env_vars'

# Misc tools
alias vencord-install='sh -c "$(curl -sS https://raw.githubusercontent.com/Vendicated/VencordInstaller/main/install.sh)"'

# Network & VPN
alias vpnhomenetwork='sudo wg-quick up homenetwork'

# Arch specific
alias pacman='sudo pacman'  # queries below use `command pacman` to skip this
alias rmpaclock='sudo rm /var/lib/pacman/db.lck'
alias rmpkg='sudo pacman -Rdd'
alias gitpkg='command pacman -Qq | grep -c -- "-git\$"'  # count of -git packages
alias cleanup='sudo pacman -Rns $(command pacman -Qtdq)'  # remove orphaned packages
alias big='expac -H M "%m\t%n" | sort -h | nl'  # installed packages by size
alias rip='expac --timefmt="%Y-%m-%d %T" "%l\t%n %v" | sort | tail -200 | nl'  # last installed

# Java - Arch specific
alias java-g='archlinux-java get'
alias java-s='archlinux-java status'
alias java-set='sudo archlinux-java set'  # takes a name listed by java-s

# KDE specific
alias plasmarestart='systemctl --user restart plasma-plasmashell'
alias fixkwin='qdbus6 org.kde.KWin /KWin reconfigure'
alias mailspring='mailspring --password-store="kwallet5"'

# Switch used GPU - hybrid GPUs (internal + NVIDIA)
command -v optimus-manager >/dev/null && alias getgpu='optimus-manager --print-mode'
command -v optimus-manager >/dev/null && alias integratedgpu='optimus-manager --switch integrated --no-confirm'
command -v optimus-manager >/dev/null && alias nvidiagpu='optimus-manager --switch nvidia --no-confirm'
command -v optimus-manager >/dev/null && alias hybridgpu='optimus-manager --switch hybrid --no-confirm'

# Hacking with airmon :)
# wifi_iface.sh finds the interface, whose name differs per machine and mode
alias wlan-monitor='sudo airmon-ng check kill && sudo airmon-ng start $(~/.config/scripts/wifi_iface.sh)'
alias wlan-managed='sudo airmon-ng stop $(~/.config/scripts/wifi_iface.sh) && sudo systemctl restart NetworkManager'
alias airodump='sudo airodump-ng $(~/.config/scripts/wifi_iface.sh)'
alias clearshakes='sudo rm -i ~/Documents/Aircrack/Handshakes/*'
alias deauth='sudo aireplay-ng $(~/.config/scripts/wifi_iface.sh) --deauth'

# Project shortcuts
function cshack --description 'alias cshack=env -C ~/Dev/Rust/deadlocked cargo run --release &'
    env -C ~/Dev/Rust/deadlocked cargo run --release $argv &
end
