(defn clamp [value / low high]
  (max low (min value high)))

(print (clamp 15 :low 0 :high 10)) ; => 10

(try
  (clamp :value 15 :low 0 :high 10)
  (except [error TypeError]
    (print f"rejected: {error}")))
