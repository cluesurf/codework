(local code (require :code))
(local handle (assert (io.open (. arg 1) "rb")))
(local content (handle:read "*a"))
(handle:close)

(local tokens [])
(each [token (string.gmatch content "%S+")]
  (table.insert tokens token))

(local size (tonumber (. tokens 1)))
(local cells (* size size))
(local left [])
(local right [])
(for [index 1 cells]
  (tset left index (tonumber (. tokens (+ 1 index))))
  (tset right index (tonumber (. tokens (+ 1 cells index)))))

(local summary (code.multiply-matrices size left right))
(print (string.format "size %d" summary.size))
(print (string.format "trace %.6f" summary.trace))
(print (string.format "sum %.6f" summary.total))
(print (string.format "corners %.6f %.6f %.6f"
                      summary.first-corner
                      summary.middle-corner
                      summary.last-corner))
