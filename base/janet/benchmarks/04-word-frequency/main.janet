(defn main [& args]
  (def input-path (get args 1))
  (unless input-path
    (eprint "Usage: janet main.janet <input_file> [top_n]")
    (os/exit 1))
  (def raw-top (get args 2))
  (def top-n (if raw-top (math/floor (or (scan-number raw-top) 10)) 10))
  (def data (slurp input-path))

  (def counts @{})
  (def word-buf @"")
  (var total 0)

  (each byte data
    (cond
      (and (>= byte 65) (<= byte 90))
      (buffer/push-byte word-buf (+ byte 32))

      (and (>= byte 97) (<= byte 122))
      (buffer/push-byte word-buf byte)

      (when (> (length word-buf) 0)
        (def word (string word-buf))
        (put counts word (+ (get counts word 0) 1))
        (++ total)
        (buffer/clear word-buf))))

  (when (> (length word-buf) 0)
    (def word (string word-buf))
    (put counts word (+ (get counts word 0) 1))
    (++ total)
    (buffer/clear word-buf))

  (def entries (pairs counts))
  (sort entries (fn [[wa ca] [wb cb]]
                  (if (not= ca cb)
                    (> ca cb)
                    (< wa wb))))

  (def unique-count (length entries))
  (def limit (min (max 0 top-n) unique-count))
  (for i 0 limit
    (def [w c] (entries i))
    (print (string/format "%s %.0f" w c)))
  (print (string/format "total %.0f unique %.0f" total unique-count)))
