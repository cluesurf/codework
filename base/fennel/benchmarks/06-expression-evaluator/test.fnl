(local code (require :code))
(local handle (assert (io.open (. arg 1) "rb")))
(each [raw-line (handle:lines)]
  (local trimmed (string.match raw-line "^%s*(.-)%s*$"))
  (when (and (> (length trimmed) 0) (~= (string.sub trimmed 1 1) "#"))
    (local (ok value) (code.evaluate-line trimmed))
    (if ok
        (do
          (local formatted (string.format "%.6f" (if (= value 0) 0.0 value)))
          (print (.. "ok " (if (= formatted "-0.000000") "0.000000" formatted))))
        (print (.. "error " value)))))
(handle:close)
