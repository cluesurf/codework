(macro swap [left right]
  `(let [temp# ,left]
     (set ,left ,right)
     (set ,right temp#)))

(var temp 10)
(var other 25)
(swap temp other)

(print temp other)
