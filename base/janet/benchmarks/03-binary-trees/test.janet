(import ./code)

(defn main [& args]
  (def raw-depth (get args 1))
  (def requested (if raw-depth (math/floor (or (scan-number raw-depth) 14)) 14))
  (def res (code/run-binary-trees requested))

  (print (string/format "stretch tree of depth %.0f\t check: %.0f" (res :stretch-depth) (res :stretch-check)))
  (each [iterations depth total] (res :depths)
    (print (string/format "%.0f\t trees of depth %.0f\t check: %.0f" iterations depth total)))
  (print (string/format "long lived tree of depth %.0f\t check: %.0f" (res :effective-max) (res :long-lived-check))))
