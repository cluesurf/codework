NB. Drop (}.) and take ({.) extract contiguous sub-ranges cleanly by start and length.
items =: 10 20 30 40 50
middle =: 3 {. 1 }. items   NB. 20 30 40
total =: +/ middle          NB. 90

ok =: (middle -: 20 30 40) *. (total = 90)
