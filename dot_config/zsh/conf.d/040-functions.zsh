# Automatically run lsd after changing directories
chpwd() {
    emulate -L zsh
    if [[ -x $(command -v lsd) ]]; then
        lsd --group-dirs first --icon=always
    else
        ls --color=auto --group-directories-first
    fi
}

