(defn swap [first second]
  (setv [first second] [second first])
  #(first second))

(print (swap 1 2)) ; => (2, 1)
