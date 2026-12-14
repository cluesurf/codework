\ Bare-metal Forth runs directly on hardware with zero OS, libc, or heap
$40002000 constant mmio-result-reg

: add-mmio ( a b -- sum )
  + $ffffffff and ;

: store-mmio-sum ( a b addr -- )
  >r add-mmio r> l! ;

19 23 add-mmio . cr \ 42
