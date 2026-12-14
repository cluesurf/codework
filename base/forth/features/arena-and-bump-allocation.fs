256 constant arena-cap
create arena-buf arena-cap allot
variable arena-used

: arena-reset ( -- )
  0 arena-used ! ;

: arena-alloc ( bytes -- addr )
  arena-used @ over + arena-cap > abort" arena overflow"
  arena-buf arena-used @ +
  swap arena-used +! ;

16 constant node-size

: build-tokens ( -- sum )
  node-size arena-alloc dup 10 swap !
  node-size arena-alloc dup 20 swap !
  node-size arena-alloc dup 30 swap !
  @ swap @ + swap @ + ;

arena-reset
build-tokens . cr \ 60
arena-used @ . cr \ 48
arena-reset
arena-used @ . cr \ 0
