REBOL [Title: "Bitwise Operators"]

mask-a: 12
mask-b: 10
both: mask-a and mask-b
either-bit: mask-a or mask-b
exclusive: mask-a xor mask-b
inverted: (complement mask-a) and 15
print reduce [both either-bit exclusive inverted]
