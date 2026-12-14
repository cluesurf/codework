;; Fennel on Lua 5.3+ provides 64-bit native integers and exact binary widths.
(local small (string.unpack "i1" (string.pack "i1" 127)))
(local port (string.unpack "I2" (string.pack "I2" 65535)))
(local counter (string.unpack "i8" (string.pack "i8" 1000000000000)))

(print small (string.packsize "i1"))
(print port (string.packsize "I2"))
(print counter (string.packsize "i8"))
