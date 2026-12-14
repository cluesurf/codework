USING: kernel prettyprint sequences ;
IN: radix-literals

: all-forty-two? ( -- ? )
    { 0b101010 0o52 0x2A } [ 42 = ] all? ;

0b101010 .        ! 42
0o52 .            ! 42
0x2A .            ! 42
all-forty-two? .  ! t
