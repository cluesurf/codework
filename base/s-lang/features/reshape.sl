% _reshape creates a new multidimensional view while preserving element order
variable flat = [1, 2, 3, 4, 5, 6];
variable mat_2x3 = _reshape(flat, [2, 3]);
variable mat_3x2 = _reshape(flat, [3, 2]);

variable s1 = array_shape(mat_2x3);
variable s2 = array_shape(mat_3x2);
vmessage("2x3 shape=(%d,%d) row1=[%d,%d,%d]", s1[0], s1[1], mat_2x3[1, 0], mat_2x3[1, 1], mat_2x3[1, 2]);
vmessage("3x2 shape=(%d,%d) row2=[%d,%d]", s2[0], s2[1], mat_3x2[2, 0], mat_3x2[2, 1]);
