: factorial ( n -- n! )
  1 swap 1+ 1 ?do i * loop ;

\ Evaluate 6! during compilation and embed 720 directly into the image
6 factorial constant fact-6

: compiled-fact-6 ( -- n )
  [ 6 factorial ] literal ;

fact-6 . cr          \ 720
compiled-fact-6 . cr \ 720
