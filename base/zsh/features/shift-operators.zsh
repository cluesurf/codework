integer left=$(( 3 << 2 ))
integer arithRight=$(( -16 >> 2 ))
integer logicalRight=$(( (-16 & 0xFFFFFFFF) >> 2 ))

print -r -- "left=$left arith=$arithRight logical=$logicalRight"
