(defn halvings [start]
  (var current start)
  (var steps 0)
  (while (> current 1)
    (set current (math/floor (/ current 2)))
    (++ steps))
  steps)

(print (halvings 16)) # 4
(print (halvings 1))  # 0
