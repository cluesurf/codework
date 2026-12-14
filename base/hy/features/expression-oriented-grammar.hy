(defn parity [number]
  (setv label
    (if (= (% number 2) 0)
      "even"
      "odd"))
  label)

(print (parity 4)) ; => even
(print (parity 7)) ; => odd
