(import hy)

(setv scale 3)
(setv form `(* ~scale x))

(print (hy.repr form))                     ; => '(* 3 x)
(print (hy.eval form :locals {"x" 5}))     ; => 15
