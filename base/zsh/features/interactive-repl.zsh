# Run interactively in a Zsh prompt or pipe commands directly into zsh:
print -r -- $'integer x=21\nprint -r -- $(( x * 2 ))' | zsh
