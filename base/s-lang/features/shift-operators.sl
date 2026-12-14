% Bitwise shifts use shl (left) and shr (arithmetic for signed, logical for unsigned)
variable left_shift = 3 shl 2;
variable arith_right = -16 shr 2;
variable logical_right = typecast(-16, UInt_Type) shr 2;

vmessage("3 shl 2 = %d", left_shift);
vmessage("-16 shr 2 = %d", arith_right);
vmessage("unsigned(-16) shr 2 = %u", logical_right);
