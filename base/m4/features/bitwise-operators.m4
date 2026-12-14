divert(`-1')dnl
define(`maskA', `12')dnl
define(`maskB', `10')dnl
divert(`0')dnl
and=eval(maskA & maskB)
or=eval(maskA | maskB)
xor=eval(maskA ^ maskB)
not4=eval((~maskA) & 15)
