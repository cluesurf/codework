\ Forth-2012 supports % (binary) and $ (hex) prefixes, plus BASE for octal
%101010 constant from-binary
8 base ! 52 decimal constant from-octal
$2A constant from-hex

: all-equal-42? ( -- flag )
  from-binary 42 =
  from-octal 42 = and
  from-hex 42 = and ;

from-binary . from-octal . from-hex . cr \ 42 42 42
all-equal-42? . cr                       \ -1 (true)
