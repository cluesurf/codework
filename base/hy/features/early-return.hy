(defn first-even [numbers]
  (for [number numbers]
    (when (= (% number 2) 0)
      (return number)))
  -1)

(print (first-even [1 3 8 10])) ; => 8
(print (first-even [1 3 5]))    ; => -1
