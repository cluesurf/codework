NB. Rank (") applies any verb directly to k-dimensional cells with no explicit loop.
matrix =: 2 2 $ 1 2 3 4
bias =: 10 20

added =: matrix +"1 bias
reversed =: |."1 matrix

ok =: (added -: 2 2 $ 11 22 13 24) *. (reversed -: 2 2 $ 2 1 4 3)
