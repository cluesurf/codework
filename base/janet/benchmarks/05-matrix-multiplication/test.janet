(import ./code)

(defn main [& args]
  (def input-path (get args 1))
  (unless input-path
    (eprint "Usage: janet test.janet <input_file>")
    (os/exit 1))
  (def res (code/multiply-matrices (slurp input-path)))
  (def [c00 cmid clast] (res :corners))

  (print (string/format "size %.0f" (res :size)))
  (print (string/format "trace %.6f" (res :trace)))
  (print (string/format "sum %.6f" (res :sum)))
  (print (string/format "corners %.6f %.6f %.6f" c00 cmid clast)))
