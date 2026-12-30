if status is-interactive
    # Aliases live here (not /etc/fish/config.fish) so every machine gets them from
    # this repo. config.fish runs last, so these win over system/distro defaults.
    alias ff='fastfetch'
    alias grep='grep --color=auto'
    # eza = modern ls. Only when installed (sudo pacman -S eza), so ls never breaks.
    if command -q eza
        alias ls='eza --icons'
        alias la='eza -a --icons --git'
    end
end

# starship looks for ~/.config/starship.toml by default; ours lives in a subfolder
set -gx STARSHIP_CONFIG ~/.config/starship/starship.toml
starship init fish | source

# >>> railway initialize >>>
# only on machines where Railway is installed
if test -f "$HOME/.railway/env.fish"
    source "$HOME/.railway/env.fish"
end
# <<< railway initialize <<<
