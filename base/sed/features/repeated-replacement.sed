# Apply x + 0 -> x and 0 + x -> x repeatedly via conditional branch t
:simplify
s/(\([^()]*\) + 0)/\1/g
s/(0 + \([^()]*\))/\1/g
s/(\([^()]*\)) + 0/\1/g
s/0 + (\([^()]*\))/\1/g
t simplify
