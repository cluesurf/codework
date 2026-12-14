(import ./code)

(defn main [& args]
  (def input-path (get args 1))
  (unless input-path
    (eprint "Usage: janet test.janet <input_file> [top_n]")
    (os/exit 1))
  (def raw-top (get args 2))
  (def top-n (if raw-top (math/floor (or (scan-number raw-top) 10)) 10))
  (def data (slurp input-path))
  (def res (code/word-frequencies data top-n))

  (each [w c] (res :top)
    (print (string/format "%s %.0f" w c)))
  (print (string/format "total %.0f unique %.0f" (res :total) (res :unique))))
