$[ code.mm $]

add-id-1 $p |- ( S 0 + 0 ) = S 0 $=
  tz add-zero-right-0 add-zero-right-step $.

add-id-2 $p |- ( S S 0 + 0 ) = S S 0 $=
  tz ts add-id-1 add-zero-right-step $.

add-comm-0-2 $p |- ( 0 + S S 0 ) = ( S S 0 + 0 ) $=
  tz ts ts add-id-2 add-comm-0 $.

add-sr-0-0 $p |- ( 0 + S 0 ) = S ( 0 + 0 ) $=
  tz add-succ-right-0 $.

add-sr-1-0 $p |- ( S 0 + S 0 ) = S ( S 0 + 0 ) $=
  tz tz add-sr-0-0 add-succ-right-step $.

add-sr-2-0 $p |- ( S S 0 + S 0 ) = S ( S S 0 + 0 ) $=
  tz ts tz add-sr-1-0 add-succ-right-step $.

verify-comm-1-2 $p |- ( S 0 + S S 0 ) = ( S S 0 + S 0 ) $=
  tz
  tz ts ts
  add-comm-0-2
  add-sr-2-0
  add-comm-step $.
