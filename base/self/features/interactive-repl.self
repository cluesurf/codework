"Interactive Self prompt session persisting bindings across evaluations"
"Self 1> lobby _AddSlots: (| x <- 21 |)."
"Self 2> x * 2."
"42"
(| parent* = traits oddball.
   x <- 21.
   eval = ( x * 2 ).
|)
