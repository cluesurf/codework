# Store function values in a list and apply them in sequence
(de addOne (X) (+ X 1))
(de square (X) (* X X))

(let (Ops (list addOne square) Val 3)
   (for Fn Ops
      (setq Val (Fn Val)) )
   (prinl Val) )
(bye)
