# pulseaudio, pipewire, wireplumber
# Export the runtime dir if it exists
if [ -d "run/user/$(id -u)" ]; then
    export XDG_RUNTIME_DIR="/run/user/$(id -u)"
fi

# Stuff for sway to make ask-pass work
export DISPLAY=:0  # Dummy value to trick SSH into using the graphical prompt


