typeset -U path
eval "$(brew shellenv)"

path=(
    $HOME/.local/bin
    $HOME/.toolbox/bin
    $HOMEBREW_PREFIX/bin
    $HOMEBREW_PREFIX/sbin
    $path
)
# >>> mise:activate >>> managed by mise — do not edit between markers
eval "$(mise activate zsh --shims)"
# <<< mise:activate <<<
