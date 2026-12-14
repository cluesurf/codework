(fn middle [triple]
  (match triple
    [_ second _] second))

(print (middle [1 42 9]))
(print (middle ["a" "b" "c"]))
