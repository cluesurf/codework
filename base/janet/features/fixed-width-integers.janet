# Janet provides exact 64-bit integers (`int/s64`, `int/u64`) and fixed-width
# binary representations via the built-in `ffi` module.
(def small-size (ffi/size :int8))
(def port-size (ffi/size :uint16))
(def counter-size (ffi/size :int64))

(def small-bytes (ffi/write :int8 127))
(def port-bytes (ffi/write :uint16 65535))
(def counter (int/s64 "1000000000000"))

(printf "int8: %d byte, value=%d" small-size (ffi/read :int8 small-bytes))
(printf "uint16: %d bytes, value=%d" port-size (ffi/read :uint16 port-bytes))
(printf "int64: %d bytes, value=%q" counter-size counter)
