#!/bin/csh -f
@ left = ( 3 << 2 )
@ arithRight = ( -16 >> 2 )
@ logicalRight = ( ( -16 >> 2 ) & 1073741823 )
echo "left=$left arith=$arithRight logical=$logicalRight"
