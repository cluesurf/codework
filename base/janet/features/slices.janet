(def items [10 20 30 40 50])
(def middle (tuple/slice items 1 4))

(pp middle)          # (20 30 40)
(print (sum middle)) # 90
