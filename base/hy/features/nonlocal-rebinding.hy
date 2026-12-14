(defn make-counter [start]
  (setv count start)
  (defn increment [step]
    (nonlocal count)
    (+= count step)
    count)
  increment)

(setv counter (make-counter 10))
(print (counter 3)) ; => 13
(print (counter 2)) ; => 15
