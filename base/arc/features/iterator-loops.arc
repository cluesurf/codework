(with (words '("ant" "bear" "cat") total 0)
  (each word words
    (= total (+ total (len word))))
  (prn total))
