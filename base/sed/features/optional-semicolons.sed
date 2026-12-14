# Separate commands by newlines without optional semicolons
s/^/left=/
s/ / right=/
s/left=\([0-9]*\)/left=(\1+1)/
s/right=\([0-9]*\)/right=(\1+1)/
s/left=\([^ ]*\) right=\(.*\)/\1 + \2/
