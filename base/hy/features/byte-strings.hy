(setv magic b"PNG\x0a")

(print (len magic))  ; => 4
(print (list magic)) ; => [80, 78, 71, 10]
(print (get magic 0) (get magic 3)) ; => 80 10
