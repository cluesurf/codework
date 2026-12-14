(setv greeting "Hello, \"world\"\n")

(assert (= (len greeting) 15))
(print (repr greeting)) ; => 'Hello, "world"\n'
(print (len greeting))  ; => 15
