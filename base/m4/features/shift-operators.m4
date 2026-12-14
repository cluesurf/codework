divert(`-1')dnl
define(`shl', `eval(3 << 2)')dnl
define(`sar', `eval(-16 >> 2)')dnl
define(`shr32', `eval((-16 >> 2) & 0x3fffffff)')dnl
divert(`0')dnl
left=shl
arith_right=sar
logical_right=shr32
