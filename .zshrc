# Override core util commands behavior with their GNU verion
PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"
PATH="/Users/zhoutan/go/bin:$PATH"

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git vi-mode fzf)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
#eval "$(pyenv init -)"
eval "$(zoxide init zsh)"


export EDITOR=/usr/bin/vim

# API key for staging cluster
export TECTON_REPO_PATH=$HOME/tecton

alias tectonctl="/usr/bin/env uv run $TECTON_REPO_PATH/infrastructure/deployment/tectonctl.py"

alias devtecton='bazel run //sdk:declarative_cli --'
eval "$(starship init zsh)"

alias restart_vpn='sudo pkill -9 -f Tunnelblick && open -a Tunnelblick'
alias devtecton='bazel run //sdk:declarative_cli --'

# mono repo
alias tfcd='function _tf_cd(){ cd $TECTON_REPO_PATH/infrastructure/deployment/clusters/"$1"} ;_tf_cd'
alias k8scd='function _k8s_cd(){ cd $TECTON_REPO_PATH/infrastructure/deployment/clusters/"$1"/k8s/applications/tecton };_k8s_cd'

alias kbapply='function _kbapply(){ cd $TECTON_REPO_PATH/infrastructure/deployment/clusters/"$1"/k8s/applications/tecton; kustomize build --load-restrictor LoadRestrictionsNone . | kubectl apply -f - --context $1 };_kbapply'

# git
alias gcp='git cherry-pick'
alias gco='git checkout'
alias gcom='git checkout master || git checkout main'
alias gnb='function _gnb(){ git checkout master && git pull && git checkout -b "$1" };_gnb'
alias gcof='git checkout $(git branch --sort=-committerdate|fzf| tr -d "[:space:]" | tr -d "*")'
alias gbc='gt branch checkout'
alias gur='gt upstack restack'
function gtcommit () {
        git add -u && (
                gt branch create "$@" || (
                        git add -u && gt branch create "$@"
                )
        )
}
function gcommit () {
        git add -u && (
                git commit "$@" || (
                        git add -u && git commit "$@"
                )
        )
}


# terraform
alias tf='terraform'
alias tfp='function _tf_p(){TECTONCTL_IAM_BETA=1 aws-vault exec terraform -- terraform "$@" };_tf_p'

alias vpn='function _vpn(){tectonctl login "$1" -c "tectonctl vpn"};_vpn'
alias vpn-clean='function _vpn(){tectonctl login "$1" --aws -c "tectonctl vpn --clean"};_vpn'
alias aws-web='function _aws_web(){cd ~; tectonctl aws-web "$1" --url | tail -n 1 | pbcopy; cd -};_aws_web'
alias jumphost='function _vpn(){tectonctl login "tecton-aux" --aws -c "tectonctl vpn --jumphost"};_vpn'
alias kssh='function _kssh(){tectonctl login "$@" };_kssh'
alias k='kubectl'
alias t='tectonctl'
alias clcd='cd ~/tecton/infrastructure/deployment/scripts/cluster_creation'
alias clcr='function _clcr(){~/tecton/infrastructure/deployment/scripts/cluster_creation/cluster_creator.py $@};_clcr'
alias cldes='function _cldes(){~/tecton/infrastructure/deployment/scripts/cluster_creation/cluster_destroyer.py $@};_cldes'


export TECTON_API_TOKEN="op://Employee/tecton-api-token/credential"
export TECTON_API_KEY="cc03bf76739f1640139888ccceda9e9c"

source ~/.buildkite
export BUILDKITE_TOKEN="op://Employee/buildkite-run-pipeline/credential"
export BUILDKITE_API_TOKEN="op://Employee/buildkite-run-pipeline/credential"
alias bkrun='op run -- bazel run --ui_event_filters=-info,-stdout,-stderr --noshow_progress //infrastructure/buildkite:run_pipeline -- '


export PAGERDUTY_API_TOKEN="op://Employee/pagerduty-api-token/credential"
export NOTION_API_TOKEN="op://Employee/notion_api_token/credential"

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terraform terraform

# For MFT cluster creation
export GITHUB_USERNAME=tanzhou007
export GITHUB_TOKEN="op://Employee/cluster_creator_github_pat/credential"

export CHRONOSPHERE_ORG_NAME=tecton
export CHRONOSPHERE_API_TOKEN="op://Employee/chronotf_api_token/credential"
export PAGERDUTY_API_KEY="op://Employee/pagerduty-api-token/credential"
alias chronotf-run='op run -- chronotf '
alias tfc='op run -- aws-vault exec terraform -- terraform '

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# Fix issue with terraform plan remote plugin errors
export GODEBUG=asyncpreemptoff=1

export NOTION_TOKEN_V2="op://Employee/notion_token/credential"

# Buildkite
function bk_planm() {
    set -x
    bkrun -p terraform-plan -m 'tf plan master' -e "CLUSTERS=${1}" -b master
}
function bk_planb() {
    set -x
    branch=`git rev-parse --abbrev-ref HEAD`
    bkrun -p terraform-plan -m 'feature branch' -e "CLUSTERS=${1}" -b $branch
}
function bk_apply() {
    set -x
    bkrun -p terraform-plan-apply -m 'apply master' -e "CLUSTERS=${1}" -b "master"
}
function bk_applyy() {
    set -x
    bkrun -p terraform-plan-apply -m 'apply master' -e "CLUSTERS=${1}" -b "master" -e 'AUTOMATED_APPLY=true'
}
function bk_applys() {
    set -x
    bkrun -p terraform-plan-apply -m 'apply master' -e "CLUSTERS=${1}" --sync
}
function bk_applyb() {
    set -x
    branch=`git rev-parse --abbrev-ref HEAD`
    bkrun -p terraform-plan-apply -m 'apply feature branch' -e "CLUSTERS=${1}" -b $branch
}
function bk_applyby() {
    set -x
    branch=`git rev-parse --abbrev-ref HEAD`
    bkrun -p terraform-plan-apply -m 'apply feature branch' -e "CLUSTERS=${1}" -b $branch -e 'AUTOMATED_APPLY=true'
}


# 1password related. Copied from: https://github.com/PeterGrace/opbash/blob/master/op.bash
function op_signin() {
    eval $(op signin --account team-tecton.1password.com)
}

function opbash_get_names() {
    op item list --format json | jq -r '.[].title'
}

function opbash_get_entry() {
    json=$(op item get "$1" --format json)
    username=$(echo $json | jq -r '.fields[]|select(.id=="username")|.value')
    password=$(echo $json | jq -r '.fields[]|select(.id=="password")|.value')
    echo "item: $1 | user: $username | pass: $password"
}

function oppw() {
    op_signin
    opname=$(opbash_get_names | fzf)
    opbash_get_entry "$opname"
}


function rmf() {
    fd | /opt/homebrew/bin/fzf -m | xargs -I{} rm -rf {}
}

export FZF_BASE=$(brew --prefix)/opt/fzf/shell
export FZF_DEFAULT_COMMAND="fd . $HOME/tecton"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd -t d . $HOME/tecton"
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

export AWS_PAGER=cat

export MARKER_KEY_GET="\C-^"
export MARKER_KEY_NEXT_PLACEHOLDER="\C-&"
[[ -s "$HOME/.local/share/marker/marker.sh" ]] && source "$HOME/.local/share/marker/marker.sh"

zvm_after_init_commands+=('[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh')


PS2="Unclosed >"

# git log show with fzf
#
# https://gist.github.com/tamphh/3c9a4aa07ef21232624bacb4b3f3c580/edit
# https://asciinema.org/a/257939
#

# git log show with fzf
gli() {

  # param validation
  if [[ ! `git log -n 1 $@ | head -n 1` ]] ;then
    return
  fi

  # filter by file string
  local filter
  # param existed, git log for file if existed
  if [ -n $@ ] && [ -f $@ ]; then
    filter="-- $@"
  fi

  # git command
  local gitlog=(
    git log
    --graph --color=always
    --abbrev=12
    --format='%C(auto)%h %an %C(blue)%s %C(yellow)%cr'
    $@
  )

  # fzf command
  local fzf=(
    fzf
    --ansi --no-sort --reverse --tiebreak=index
    --preview "f() { set -- \$(echo -- \$@ | grep -o '[a-f0-9]\{7\}'); [ \$# -eq 0 ] || git show --color=always \$1 $filter; }; f {}"
    --bind "ctrl-q:abort,ctrl-m:execute:
                (grep -o '[a-f0-9]\{7\}' | head -1 |
                xargs -I % sh -c 'git show --color=always % $filter | less -R') << 'FZF-EOF'
                {}
                FZF-EOF"
   --preview-window=right:60%
  )

  # piping them
  $gitlog | $fzf
}

export XDG_CONFIG_HOME="$HOME/.config/"
export TECTONCTL_USE_OPENVPN=1
export DOCKER_HOST="unix://${HOME}/.colima/default/docker.sock"
export SKAFFOLD_KUBE_CONTEXT=colima

bindkey "\e." insert-last-word
export PATH="${AQUA_ROOT_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/aquaproj-aqua}/bin:$PATH"

export HISTTIMEFORMAT="%F %T "
alias vim=nvim

export NVM_DIR="$HOME/.config//nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

. "$HOME/.atuin/bin/env"

eval "$(atuin init zsh)"

alias dotfiles='/opt/homebrew/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

