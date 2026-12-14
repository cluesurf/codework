(fn second-value [pair]
  (let [[_ second] pair]
    second))

(print (second-value [10 42]))
(print (second-value ["skip" "keep"]))
