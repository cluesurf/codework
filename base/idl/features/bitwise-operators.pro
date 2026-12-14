COMPILE_OPT idl2

mask_a = 0b1100
mask_b = 0b1010

and_val = mask_a AND mask_b
or_val = mask_a OR mask_b
xor_val = mask_a XOR mask_b
not_val = (NOT mask_a) AND 0b1111

PRINT, and_val, or_val, xor_val, not_val
END
