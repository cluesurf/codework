;; Fennel `lshift` and `rshift` compile to Lua's logical shifts (`<<`, `>>`).
(local left-shifted (lshift 3 2))
(local arithmetic-right (// -16 4))
(local logical-right-32 (rshift (band -16 0xffffffff) 2))

(print left-shifted arithmetic-right logical-right-32)
