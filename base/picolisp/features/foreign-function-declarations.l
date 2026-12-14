# Call libc abs(int) -> int directly via native FFI
(de cAbs (Value)
   (native "@" "abs" 'I Value) )

(prinl (cAbs -42) " " (cAbs 17))
(bye)
