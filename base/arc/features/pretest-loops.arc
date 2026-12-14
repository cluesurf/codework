(def halvings (n)
  (let steps 0
    (while (> n 1)
      (= n (trunc (/ n 2)))
      (++ steps))
    steps))

(prn (halvings 1))
(prn (halvings 16))
