(defn threaded-sum [left right]
  (let [left-slot (promise)
        right-slot (promise)
        first-thread (Thread. #(deliver left-slot (reduce + 0 left)))
        second-thread (Thread. #(deliver right-slot (reduce + 0 right)))]
    (.start first-thread)
    (.start second-thread)
    (.join first-thread)
    (.join second-thread)
    (+ @left-slot @right-slot)))

(println (threaded-sum [1 2 3] [4 5 6])) ; => 21
