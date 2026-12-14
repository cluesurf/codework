(import ./code)

(defn main [& args]
  (when (< (length args) 5)
    (eprint "Usage: janet test.janet <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
    (os/exit 1))
  (def input-path (args 1))
  (def output-path (args 2))
  (def out-w (math/floor (scan-number (args 3))))
  (def out-h (math/floor (scan-number (args 4))))
  (def res (code/process-image (slurp input-path) out-w out-h))

  (spit output-path (res :bytes))
  (print (string/format "dimensions %.0fx%.0f min %.0f max %.0f mean %.4f sum %.0f"
                        out-w out-h (res :min) (res :max) (res :mean) (res :sum))))
