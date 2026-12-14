(import threading)

(defn threaded-sum [left right]
  (setv slots [0 0])
  (defn worker [index values]
    (setv (get slots index) (sum values)))
  (setv first (threading.Thread :target worker :args #(0 left)))
  (setv second (threading.Thread :target worker :args #(1 right)))
  (.start first)
  (.start second)
  (.join first)
  (.join second)
  (+ (get slots 0) (get slots 1)))

(print (threaded-sum [1 2 3] [4 5 6])) ; => 21
