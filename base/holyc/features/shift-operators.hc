I32 neg = -16;
I32 left = 3 << 2;
I32 arith = neg >> 2;
// HolyC postfix cast neg(U32) forces logical zero-filling right shift
U32 logical = neg(U32) >> 2;

"left=%d arith=%d logical=%u\n", left, arith, logical;
