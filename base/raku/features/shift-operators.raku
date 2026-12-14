my Int $left-shifted  = 3 +< 2;
my Int $arith-right   = -16 +> 2;
my Int $logical-right = (-16 +& 0xFFFF_FFFF) +> 2;

say $left-shifted;
say $arith-right;
say $logical-right;
