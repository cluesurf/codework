(import hy)

(setv middle [2 3 4])
(setv flat `[1 ~@middle 5])
(setv trimmed `[1 ~@[] 5])

(print (len flat))        ; => 5
(print (hy.eval flat))    ; => [1, 2, 3, 4, 5]
(print (hy.eval trimmed)) ; => [1, 5]
