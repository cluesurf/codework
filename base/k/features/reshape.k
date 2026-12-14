/ Dyadic `(rows;cols)#vec` reshapes a flat vector into a 2D array in order.
flat:1 2 3 4 5 6
as2x3:(2;3)#flat   / (1 2 3; 4 5 6)
as3x2:(3;2)#flat   / (1 2; 3 4; 5 6)
(as2x3;as3x2)
