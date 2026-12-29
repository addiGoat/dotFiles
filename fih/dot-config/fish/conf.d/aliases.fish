# necessary
alias yay paru

# general applications
abbr b          'bat'
abbr fet        'hyfetch'
abbr lg         'lazygit'
abbr manc       'cppman'
abbr ng         'nvim +Neogit'
abbr py         'python3'
abbr ssh        'kitten ssh'
abbr stow       'stow --dotfiles'
abbr v          'nvim'

# jj abbreviations
abbr --add --position anywhere -- -r- '-r @-'

abbr jjd 'jj describe'
abbr jjl 'jj log'
abbr jjn 'jj new'
abbr jjp 'jj split'
abbr jjs 'jj status'

# Helpers

abbr -a thatone --position command --function __thatone
abbr :q         'exit'
abbr cx         'chmod +x'
abbr fixlock    'sudo systemctl restart sddm'
abbr fixportal  'systemctl --user restart xdg-desktop-portal.service'
abbr ghrc       'gh repo create --private --source=. --remote=origin --push'
abbr jjgp       'jj git push --bookmark main --remote cherri --remote origin'
abbr mesonc     'meson compile -C build'
abbr neoreal    'neovide -- --listen "$XDG_RUNTIME_DIR/unreal-nvim.sock" & disown'
abbr pyenv      'source .venv/bin/activate.fish'
abbr userctl    'systemctl --user'

## ---- replace/modify builtins ----

# Abbreviate ls to eza function, to hide additional cosmetic flags
abbr ls         'eza'
abbr ll         'eza -l --no-user'

# Color cli output as needed
alias grep     'grep --color=auto'

# Automatically pipe help output through bat
abbr -a --position anywhere -- --help '--help | bat -plhelp'

abbr nvimlab "env NVIM_APPNAME=nvimlab nvim"
