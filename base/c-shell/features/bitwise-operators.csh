#!/bin/csh -f
@ maskA = 12
@ maskB = 10
@ bitAnd = ( $maskA & $maskB )
@ bitOr  = ( $maskA | $maskB )
@ bitXor = ( $maskA ^ $maskB )
@ bitNot = ( ( ~ $maskA ) & 15 )
echo "and=$bitAnd or=$bitOr xor=$bitXor not=$bitNot"
