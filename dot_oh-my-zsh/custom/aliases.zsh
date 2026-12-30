# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.

alias zshconf="nvim ~/.zshrc"
alias zshsrc="source ~/.zshrc"
ohmyzsh() {
    cd ~/.oh-my-zsh && "$EDITOR" .
}
nvimconf() {
    tmux-res ~/.config/nvim/
}
olcapy() {
    cd ~/openLCA-data-1.4/python && "$EDITOR" .
}
mybin() {
    cd ~/.local/my/bin && "$EDITOR" .
}
chezmoiconf() {
    tmux-res ~/.local/share/chezmoi/
}
alias alacrittyconf="nvim ~/.config/alacritty/alacritty.toml"
alias ghosttyconf="nvim ~/.config/ghostty/config"

opencodeconf() {
  cd ~/.config/opencode && "$EDITOR"
}

secrets() {
  cd ~/.config/secrets && "$EDITOR"
}

devconf() {
  cd ~/.config/dev && "$EDITOR"
}

alias dn="dev -i nvim"
alias doc="dev -i opencode"

alias py="python3.14"
alias python="python3.14"

# Git (not found with the git plugin)
alias gcfx="git commit --fixup"
alias gcwip="git commit -m \"WIP\""

alias v="nvim"
alias o="dev opencode"

# openTofu
alias tf='tofu'
alias tfa='tofu apply'
alias tfc='tofu console'
alias tfva='tofu validate'
alias tfv='tofu --version'
alias tfd='tofu destroy'
alias tff='tofu fmt'
alias tfg='tofu graph'
alias tfim='tofu import'
alias tfin='tofu init'
alias tfo='tofu output'
alias tfor='tofu output -raw'

# SSH to Proxmox
alias sshprox1="ssh 51.89.67.15 -L 9001:127.0.0.1:8006"
alias sshprox2="ssh 54.36.108.24 -L 9002:127.0.0.1:8006"
alias sshprox3="ssh 51.83.140.180 -L 9003:127.0.0.1:8006"

# devcontainer
alias dc="devcontainer"
alias dcu="devcontainer up"
alias dce="devcontainer exec"
alias dcez="devcontainer exec --workspace-folder . zsh"

# docker
alias dkps='docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Ports}}\t{{.Status}}\t{{.RunningFor}}"'
alias dkpsa='docker ps -a --format "table {{.ID}}\t{{.Names}}\t{{.Ports}}\t{{.Status}}\t{{.RunningFor}}"'
