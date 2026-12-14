\ POSTPONE compiles THEN's compilation semantics into the enclosing word
: endif ( -- )
  postpone then ; immediate

: maybe-ten ( flag -- 10 | )
  if 10 endif ;

true maybe-ten . cr        \ 10
false maybe-ten depth . cr \ 0 (empty stack)
