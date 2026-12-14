(defn dynamic-sequence []
  (let [slot 10
        sum (+ slot 5)
        slot "ten"
        length (count slot)]
    [sum length]))

(println (dynamic-sequence)) ; => [15 3]
