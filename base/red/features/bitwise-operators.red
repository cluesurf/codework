Red []

mask-a: 12  ; 0b1100
mask-b: 10  ; 0b1010

print mask-a and mask-b           ; 8  (0b1000)
print mask-a or mask-b            ; 14 (0b1110)
print mask-a xor mask-b           ; 6  (0b0110)
print (complement mask-a) and 15  ; 3  (0b0011)
