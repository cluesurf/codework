%1100 constant mask-a
%1010 constant mask-b
%1111 constant nibble-mask

mask-a mask-b and . cr             \ 8  (%1000)
mask-a mask-b or . cr              \ 14 (%1110)
mask-a mask-b xor . cr             \ 6  (%0110)
mask-a invert nibble-mask and . cr \ 3  (%0011)
