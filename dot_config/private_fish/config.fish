set -U fish_greeting

# Aliases
alias lg="lazygit"
alias ls="eza --icons --hyperlink auto"
alias rg="rg -uuS"
alias fd="fd -H"
alias pacdiff="sudo env DIFFPROG='nvim -d' pacdiff"
alias yeet="git push --force-with-lease"
alias shipit="git push"
alias sure="git add . && git rebase --continue"
alias based="git rebase --autostash --autosquash --rebase-merges --committer-date-is-author-date --update-refs"

# Bins
fish_add_path $HOME/bin
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.cargo/bin
fish_add_path $HOME/.dotnet/tools

# Zoxide https://github.com/ajeetdsouza/zoxide
zoxide init fish | source

# Starship https://starship.rs/
starship init fish | source
