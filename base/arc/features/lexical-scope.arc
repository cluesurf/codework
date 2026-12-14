(= base 10)

(def add-base (x)
  (+ x base))

(def run-caller ()
  (let base 100
    (add-base 5)))

(prn (run-caller))
