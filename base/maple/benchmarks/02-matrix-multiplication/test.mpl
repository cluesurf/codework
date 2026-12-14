read "code.mpl":

matrix_a := Matrix([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 9.0]], datatype=float[8]):
matrix_b := Matrix([[9.0, 8.0, 7.0], [6.0, 5.0, 4.0], [3.0, 2.0, 1.0]], datatype=float[8]):

summary := MatrixMultiplySummary(matrix_a, matrix_b):
if abs(summary[2] - 189.0) > 1e-4 or
   abs(summary[3] - 621.0) > 1e-4 or
   abs(summary[4] - 30.0) > 1e-4 or
   abs(summary[5] - 69.0) > 1e-4 or
   abs(summary[6] - 90.0) > 1e-4 then
    error "FAIL matrix summary mismatch: %1", summary;
end if:

printf("size %d\n", summary[1]):
printf("trace %.6f\n", summary[2]):
printf("sum %.6f\n", summary[3]):
printf("corners %.6f %.6f %.6f\n", summary[4], summary[5], summary[6]):
