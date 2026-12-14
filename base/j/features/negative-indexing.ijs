NB. Negative indices count backward from the end of an array (_1 is last, _2 next).
tail_pair =: 3 : '_1 _2 { y'

result =: tail_pair 10 20 30 40 50   NB. 50 40
ok =: result -: 50 40
