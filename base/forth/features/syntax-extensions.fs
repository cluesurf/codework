\ Extend Forth control syntax with: N times-do ... end-times
: times-do ( C: -- do-sys ) ( n -- )
  0 postpone literal postpone ?do ; immediate

: end-times ( C: do-sys -- )
  postpone loop ; immediate

variable total

: add-repeats ( n -- sum )
  0 total !
  times-do
    1 total +!
  end-times
  total @ ;

3 add-repeats . cr \ 3
0 add-repeats . cr \ 0
