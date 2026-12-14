NB. J9.4+ dispatches independent scalar iterations concurrently via t. at rank 0.
0 T. ''
0 T. ''

parallel_square =: 3 : 0
  if. 0 = # y do. 0 $ 0 return. end.
  > (*: t. '') "0 y
)

r1 =: parallel_square 1 2 3 4 5 6   NB. 1 4 9 16 25 36
r2 =: parallel_square 0 $ 0         NB. empty
ok =: (r1 -: 1 4 9 16 25 36) *. (0 = # r2)
