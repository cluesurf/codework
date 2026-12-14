(import array [array])

(setv items (array "i" [10 20 30 40 50]))
(setv middle (cut (memoryview items) 1 4))

(print (list middle)) ; => [20, 30, 40]
(print (sum middle))  ; => 90
