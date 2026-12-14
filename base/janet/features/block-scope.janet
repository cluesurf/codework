(defn block-scope-demo []
  (def total 10)
  (def inner-total
    (do
      (def total 25)
      total))
  [inner-total total])

(pp (block-scope-demo)) # (25 10)
