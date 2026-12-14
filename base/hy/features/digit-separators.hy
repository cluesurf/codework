(setv one-million 1_000_000)

(assert (= one-million 1000000))
(print one-million)              ; => 1000000
(print (= one-million 1000000))  ; => True
