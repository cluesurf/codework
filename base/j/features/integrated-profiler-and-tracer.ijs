NB. Built-in J Performance Monitor (jpm) and timing foreign 6!:2 profile hotspots.
load 'jpm'

fib =: 3 : 0
  if. y <: 1 do. y return. end.
  (fib y - 1) + (fib y - 2)
)

start_jpm_ 1000000
elapsed =: 6!:2 'result =: fib 30'
report =: showtotal_jpm_ ''
ok =: (result = 832040) *. (elapsed >: 0)
