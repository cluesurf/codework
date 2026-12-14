(let [middle [2 3 4]
      flat `[1 ~@middle 5]]
  (assert (= flat [1 2 3 4 5])))
