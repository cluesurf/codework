# Unevaluated names are interned symbols compared by identity in constant time.
left := 'ready':
right := 'ready':
paused := 'paused':

print(type(left, symbol));                            # true
print(evalb(left = right));                           # true
print(evalb(addressof(left) = addressof(right)));     # true
print(evalb(left = paused));                          # false
