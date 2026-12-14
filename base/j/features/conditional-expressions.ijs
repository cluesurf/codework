NB. Workaround: Agenda @. selects one branch verb from a gerund into a binding.
classify =: ('cold'"_)`('mild'"_)`('hot'"_) @. ((>:&30) + (>:&15))

tier =: classify 32
r_mild =: classify 20
r_cold =: classify 5
ok =: (tier -: 'hot') *. (r_mild -: 'mild') *. (r_cold -: 'cold')
