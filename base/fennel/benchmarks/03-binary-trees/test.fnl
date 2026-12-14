(local code (require :code))
(local maximum-depth (or (tonumber (. arg 1)) 14))
(each [_ line (ipairs (code.run-binary-trees maximum-depth))]
  (print line))
