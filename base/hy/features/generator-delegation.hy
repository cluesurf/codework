(defn inner []
  (yield 1)
  (yield 2))

(defn all-items []
  (yield 0)
  (yield-from (inner))
  (yield 3))

(print (list (all-items))) ; => [0, 1, 2, 3]
