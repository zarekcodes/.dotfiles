# Switch the Neovim colorscheme live by writing ~/.local/state/theme-name.
# Open nvim instances watch that file (nvim/lua/plugins/colorscheme.lua).
# Note: on Noctalia machines, Noctalia overwrites theme-name when applying a palette.
function theme --description 'theme koda|nord|tokyonight|dragon: set the nvim colorscheme'
    set -l f ~/.local/state/theme-name
    if test (count $argv) -eq 0
        cat $f 2>/dev/null; or echo nord
        return
    end
    switch $argv[1]
        case koda nord tokyonight dragon
            mkdir -p (dirname $f); and echo $argv[1] >$f
        case '*'
            echo "usage: theme [koda|nord|tokyonight|dragon]" >&2
            return 1
    end
end
complete -c theme -f -a 'koda nord tokyonight dragon'
