(setv base 10)

(defn add-base [value]
  (+ value base))

(defn call-with-shadow []
  (setv base 100)
  (add-base 5))

(print (call-with-shadow)) ; => 15
