variable buffer-ptr

\ Allocate 4 heap cells, sum them, free the block, and null the pointer
: sum-heap-array ( -- sum )
  4 cells allocate throw buffer-ptr !
  5  buffer-ptr @ 0 cells + !
  10 buffer-ptr @ 1 cells + !
  15 buffer-ptr @ 2 cells + !
  20 buffer-ptr @ 3 cells + !
  0
  4 0 do
    buffer-ptr @ i cells + @ +
  loop
  buffer-ptr @ free throw
  0 buffer-ptr ! ;

sum-heap-array . cr \ 50
buffer-ptr @ . cr   \ 0
