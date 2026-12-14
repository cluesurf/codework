greeting=$'Hello, "world"\n'
print -rn -- "$greeting"
[[ ${greeting[-1]} == $'\n' ]] && print -r -- "length=${#greeting} ends_with_newline=true"
