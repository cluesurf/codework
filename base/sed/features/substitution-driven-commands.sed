# Substitute command and operator into pattern space, then execute via e
s/^cmd=\([^ ]*\) op=\([^ ]*\)$/\1 6 \2 7/e
