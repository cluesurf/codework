NB. Rank agreement broadcasts a 1D row bias across every row of a 2x2 matrix.
matrix =: 2 2 $ 1 2 3 4
bias =: 10 20

result =: matrix +"1 bias
expected =: 2 2 $ 11 22 13 24
ok =: result -: expected
