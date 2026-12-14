(let [slot 10
      sum (+ slot 5)
      slot "ten"
      length (count slot)]
  (assert (= sum 15))
  (assert (= length 3)))
