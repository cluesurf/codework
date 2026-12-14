mask-a = 2r1100
mask-b = 2r1010

and-bits = mask-a .&. mask-b
or-bits = mask-a .|. mask-b
xor-bits = mask-a .^. mask-b
not-bits = (~mask-a) .&. 2r1111

console.log and-bits, or-bits, xor-bits, not-bits
