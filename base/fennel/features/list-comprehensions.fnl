(fn even-squares [start stop]
  (fcollect [number start stop]
    (when (= (% number 2) 0)
      (* number number))))

(print (table.concat (even-squares 1 10) ", "))
