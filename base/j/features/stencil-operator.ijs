NB. Tessellation cut (;._3) slides a 3-element window over zero-padded neighborhoods.
stencil_sum =: 3 : '(1 ,: 3) +/ ;._3 (0 , y , 0)'

r1 =: stencil_sum 1 2 3 4 5   NB. 3 6 9 12 9
r2 =: stencil_sum 10 20 30    NB. 30 60 50
ok =: (r1 -: 3 6 9 12 9) *. (r2 -: 30 60 50)
