(defn odd-squares [numbers]
  (dfor number numbers
        :if (= (% number 2) 1)
        number (* number number)))

(print (odd-squares [1 2 3 4 5])) ; => {1: 1, 3: 9, 5: 25}
