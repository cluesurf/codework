// HolyC uses 64-bit IEEE-754 F64 (1.0 -> 0x3FF0000000000000)
union FloatBits
{
  F64 f;
  U64 bits;
};

FloatBits fb;
fb.f = 1.0;
"0x%016X\n", fb.bits;
