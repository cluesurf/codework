(defn first-even [numbers]
  (prompt :found
    (each number numbers
      (when (even? number)
        (return :found number)))
    -1))

(print (first-even [1 3 8 10])) # 8
(print (first-even [1 3 5]))    # -1
