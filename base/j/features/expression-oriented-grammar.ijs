NB. Agenda @. evaluates only the selected branch expression directly into a binding.
parity =: ('even'"_)`('odd'"_) @. (2&|)

label_even =: parity 4   NB. 'even'
label_odd =: parity 7    NB. 'odd'
ok =: (label_even -: 'even') *. (label_odd -: 'odd')
