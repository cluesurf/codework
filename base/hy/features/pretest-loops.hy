(defn halvings [number]
  (setv steps 0)
  (while (> number 1)
    (//= number 2)
    (+= steps 1))
  steps)

(print (halvings 16)) ; => 4
(print (halvings 1))  ; => 0
