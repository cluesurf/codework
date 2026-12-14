(defn block-scope-demo []
  (let [total 10
        inner-total (let [total 25]
                      total)]
    [inner-total total]))

(println (block-scope-demo)) ; => [25 10]
