# Bind libc's `abs(int)` directly from the active process via built-in FFI.
(ffi/context nil)
(ffi/defbind-alias c-abs abs :int32 [value :int32])

(print (c-abs -42)) # 42
(print (c-abs 17))  # 17
