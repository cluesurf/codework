# System primitive &ffi binds and invokes external C symbols from shared libraries directly.
CAbs ← |1.1 &ffi ["libc.so.6" "int" "abs" "int"] ¤□

FromNeg ← CAbs ¯42
FromPos ← CAbs 17

⍤ "abs(-42) should be 42" =42 FromNeg
⍤ "abs(17) should be 17" =17 FromPos
&p [FromNeg FromPos]
