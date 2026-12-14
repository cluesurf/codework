/ K4 binds external C shared-library symbols with dyadic 2: (lib 2: (`symbol; arity)).
loadLibcAbs:{[] `:./libc_shim 2:(`k_abs;1)}

/ Pure-K reference matching libc abs(Int32) -> Int32:
cAbs:{[value] $[value<0; -value; value]}
(cAbs -42; cAbs 17)   / 42 17
