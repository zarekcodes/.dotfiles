# ~/.local/bin holds the claude launcher (and other user binaries). Nothing
# else in a clean login adds it, so do it here. -g keeps it out of the
# tracked fish_variables file.
fish_add_path -g ~/.local/bin
fish_add_path -g ~/opt/cuda/bin

if status is-interactive
    # Commands to run in interactive sessions can go here
end
starship init fish | source

# >>> railway initialize >>>
test -f "$HOME/.railway/env.fish"; and source "$HOME/.railway/env.fish"
# <<< railway initialize <<<
