NB. An adverb returning the bonded verb m&+ captures step directly in an anonymous verb.
make_adder =: 1 : 'm&+'

add_five =: 5 make_adder
r1 =: add_five 7       NB. 12
r2 =: 10 make_adder 3  NB. 13
inline_call =: {{ y + 5 }} 7
ok =: (r1 = 12) *. (r2 = 13) *. (inline_call = 12)
