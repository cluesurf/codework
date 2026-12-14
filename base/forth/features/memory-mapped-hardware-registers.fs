\ Bare-metal MMIO register address (0x40001000) and bitfield constants
$40001000 constant uart-control-addr
$01 constant uart-enable-mask
1   constant uart-baud-shift
$7f constant uart-baud-mask

: encode-uart-control ( baud-divider enable -- word )
  uart-enable-mask and
  swap uart-baud-mask and uart-baud-shift lshift
  or ;

: write-uart-control ( baud-divider enable addr -- )
  >r encode-uart-control r> l! ;

: read-uart-control ( addr -- word )
  l@ ;

\ Verify 32-bit register layout: (12 << 1) | 1 = 0x19
create uart-reg-buf 4 allot
12 1 uart-reg-buf write-uart-control
uart-reg-buf read-uart-control hex . decimal cr \ 19
