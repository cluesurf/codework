(def parse-positive (text)
  (let n (coerce text 'int)
    (if (<= n 0) (err "non-positive integer") n)))

(def safe-parse (text)
  (on-err (fn (ex) 0)
          (fn () (parse-positive text))))

(prn (safe-parse "-4"))
(prn (safe-parse "12"))
