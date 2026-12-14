; newLISP isolates lexical bindings via dedicated contexts
(context 'Adder)
(set 'base 10)
(define (Adder:add-base x)
  (+ x base))
(context MAIN)

(define (run-caller)
  (let (base 100)
    (Adder:add-base 5)))

(println (run-caller))
