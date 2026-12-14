(fn add-one [value]
  (+ value 1))

(fn square [value]
  (* value value))

(fn apply-all [operations initial]
  (accumulate [current initial _ operation (ipairs operations)]
    (operation current)))

(print (apply-all [add-one square] 3))
