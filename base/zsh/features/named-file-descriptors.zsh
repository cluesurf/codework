tempFile=$(mktemp)
exec {outFd}>"$tempFile"
print -r -u "$outFd" -- "line one"
exec {outFd}>&-

content=$(<"$tempFile")
print -r -- "$content"
