(local code (require :code))
(local input-path (. arg 1))
(local top-count (or (tonumber (. arg 2)) 10))
(local handle (assert (io.open input-path "rb")))
(local text (handle:read "*a"))
(handle:close)

(local (entries total-words unique-words) (code.count-words text top-count))
(each [_ entry (ipairs entries)]
  (print (string.format "%s %d" entry.word entry.count)))
(print (string.format "total %d unique %d" total-words unique-words))
