(macro splice-middle [middle]
  (local result [1])
  (each [_ item (ipairs middle)]
    (table.insert result item))
  (table.insert result 5)
  result)

(macro sum-with-tail [items]
  `(+ 1 ,(unpack items)))

(local full-list (splice-middle [2 3 4]))
(local edge-list (splice-middle []))

(print (table.concat full-list ", "))
(print (table.concat edge-list ", "))
(print (sum-with-tail [2 3 4]))
