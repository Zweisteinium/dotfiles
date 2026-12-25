# Auto-generated from ~/.config/shell/.env_vars - do not edit.
# Run ~/.config/fish/convert_shell_config.fish to regenerate.

# English messages, German units and formats. LC_ALL would override all LC_* below.
set -gx LANG en_US.UTF-8
set -gx LC_ADDRESS de_DE.UTF-8
set -gx LC_IDENTIFICATION de_DE.UTF-8
set -gx LC_MEASUREMENT de_DE.UTF-8
set -gx LC_MONETARY de_DE.UTF-8
set -gx LC_NAME de_DE.UTF-8
set -gx LC_NUMERIC de_DE.UTF-8
set -gx LC_PAPER de_DE.UTF-8
set -gx LC_TELEPHONE de_DE.UTF-8
set -gx LC_TIME de_DE.UTF-8

# Render on the NVIDIA GPU of hybrid laptops, only while its driver is loaded
[ -d /proc/driver/nvidia ] && set -gx __NV_PRIME_RENDER_OFFLOAD 1
[ -d /proc/driver/nvidia ] && set -gx __GLX_VENDOR_LIBRARY_NAME nvidia
[ -d /proc/driver/nvidia ] && set -gx __VK_LAYER_NV_optimus NVIDIA_only

# Multithreaded make
set -gx MAKEFLAGS "-j$(nproc)"

# Rust cargo stuff
# source "$HOME/.cargo/env"
# export CARGO_INCREMENTAL=1                      # Enable cargo incremental compilation
# export CARGO_TARGET_DIR="$HOME/.cargo/cache"    # Set the cargo target directory for incremental compilation

# Set default editor
set -gx EDITOR "nvim"

# User-installed command-line tools
fish_add_path "$HOME/.local/bin"

# Launch steam always with 1.25 scaling (doesn't seem to work...)
set -gx STEAM_FORCE_DESKTOPUI_SCALING 1.25

# Multithreaded cmake builds (ninja is parallel by default)
set -gx CMAKE_BUILD_PARALLEL_LEVEL $(nproc)

# NVM Config
# Not translated (fish cannot parse this value):
#   export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
# Not translated (not an export):
#   [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
