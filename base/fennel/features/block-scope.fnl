(fn block-scope-demo []
  (local total 10)
  (local inner-total
    (let [total 25]
      total))
  (values inner-total total))

(print (block-scope-demo))
