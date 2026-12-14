MATRIX.
  COMPUTE slice1 = {1, 2; 3, 4; 5, 6}.
  COMPUTE slice2 = {7, 8; 9, 10; 11, 12}.
  COMPUTE out_j1 = {slice1(1, :); slice2(1, :)}.
  COMPUTE out_j2 = {slice1(2, :); slice2(2, :)}.
  COMPUTE out_j3 = {slice1(3, :); slice2(3, :)}.
  PRINT {out_j1; out_j2; out_j3}.
END MATRIX.
