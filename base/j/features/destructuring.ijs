NB. Space-separated left-hand names unpack vectors and boxed pairs in one step.
point =: 3 4
'x y' =: point

record =: 'Ada' ; 42
'name score' =: record

ok =: (x = 3) *. (y = 4) *. (name -: 'Ada') *. (score = 42)
