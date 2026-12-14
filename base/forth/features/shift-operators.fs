\ LSHIFT shifts left, ARSHIFT preserves sign, RSHIFT fills leading zeros
3 2 lshift . cr                 \ 12
-16 2 arshift . cr              \ -4
-16 $ffffffff and 2 rshift . cr \ 1073741820
