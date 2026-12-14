# Map mode to target label 200 or 300 and branch directly to it
s/^mode=1$/target=200/
s/^mode=2$/target=300/
/^target=200$/b 200
/^target=300$/b 300
b end
:200
s/.*/result=label_200/
b end
:300
s/.*/result=label_300/
:end
