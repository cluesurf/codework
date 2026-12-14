(defn middle [triple]
  (match triple
    [_ center _] center))

(print (middle [1 42 9]))       # 42
(print (middle ["a" "b" "c"])) # b
