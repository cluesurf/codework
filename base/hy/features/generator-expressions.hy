(defn sum-large-squares [numbers]
  (sum (gfor number numbers
             :if (> number 2)
             (* number number))))

(print (sum-large-squares [1 2 3 4 5])) ; => 50
