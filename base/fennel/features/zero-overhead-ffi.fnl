;; On LuaJIT (`fennel --lua luajit`), the built-in `ffi` emits direct C calls.
(local ffi (require :ffi))
(ffi.cdef "double hypot(double x, double y);")

(fn c-hypot [first second]
  (ffi.C.hypot first second))

(print (c-hypot 3.0 4.0))
(print (c-hypot 5.0 12.0))
