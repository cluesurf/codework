(defn word-frequencies [data top-n]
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
  (def top (array/slice entries 0 limit))
  {:top top :total total :unique unique-count})
