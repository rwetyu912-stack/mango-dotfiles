# Starship prompt simpel (config: ~/.config/starship.toml)
if status is-interactive; and command -v starship >/dev/null
    starship init fish | source
end
