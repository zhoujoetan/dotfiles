eval "$(/opt/homebrew/bin/brew shellenv)"
eval "$(pyenv init --path)"
export PATH="$PATH:${HOME}/bin"
if [ -f ~/.zshrc ]; then
        . ~/.zshrc
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
