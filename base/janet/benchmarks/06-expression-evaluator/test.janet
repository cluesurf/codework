(import ./code)

(defn main [& args]
  (def input-path (get args 1))
  (unless input-path
    (eprint "Usage: janet test.janet <input_file>")
    (os/exit 1))
  (each raw (string/split "\n" (slurp input-path))
    (def line (string/trim raw))
    (when (and (> (length line) 0) (not (string/has-prefix? "#" line)))
      (print (code/evaluate-line line)))))
