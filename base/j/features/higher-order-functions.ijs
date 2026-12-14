NB. Adverbs accept a verb operand u and return a derived verb composing u twice.
apply_twice =: 1 : 'u @: u'

r1 =: (+&3) apply_twice 4   NB. 10
r2 =: (*&2) apply_twice 3   NB. 12
ok =: (r1 = 10) *. (r2 = 12)
