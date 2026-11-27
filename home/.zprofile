typeset -U path
eval "$(brew shellenv)"

path=(
    $HOME/.local/bin
    $HOMEBREW_PREFIX/bin
    $HOMEBREW_PREFIX/sbin
    $path
)
