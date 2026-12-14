(fn map-list [items transform]
  (icollect [_ item (ipairs items)]
    (transform item)))

(fn reduce-list [items combine]
  (var result (. items 1))
  (for [index 2 (length items)]
    (set result (combine result (. items index))))
  result)

(local shifted (map-list [10 20 30] #(+ $1 5)))
(local product (reduce-list [2 3 4] #(* $1 $2)))

(local entries [["b" 2] ["a" 1] ["c" 3]])
(table.sort entries #(< (. $1 1) (. $2 1)))

(print (table.concat shifted ", ") product (. (. entries 1) 1))
