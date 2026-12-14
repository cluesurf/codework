NB. Monadic Do (".) parses and evaluates a J expression string dynamically at runtime.
expr1 =: '6 * 7'
expr2 =: '10 + 5 * 2'

r1 =: ". expr1   NB. 42
r2 =: ". expr2   NB. 20
ok =: (r1 = 42) *. (r2 = 20)
