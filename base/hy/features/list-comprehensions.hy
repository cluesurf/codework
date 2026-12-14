(defn even-squares [numbers]
  (lfor number numbers
        :if (= (% number 2) 0)
        (* number number)))

(print (even-squares (range 1 11))) ; => [4, 16, 36, 64, 100]
