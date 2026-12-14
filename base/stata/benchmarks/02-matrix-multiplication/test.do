clear all
quietly do "code.do"

mata:
A = (1, 2, 3 \ 4, 5, 6 \ 7, 8, 9)
B = (9, 8, 7 \ 6, 5, 4 \ 3, 2, 1)
summary = matrix_multiply_summary(A, B)

if (abs(summary[2] - 189) > 1e-4 | abs(summary[3] - 621) > 1e-4 |
    abs(summary[4] - 30) > 1e-4 | abs(summary[5] - 69) > 1e-4 |
    abs(summary[6] - 90) > 1e-4) {
    errprintf("FAIL matrix summary mismatch\n")
    exit(1)
}

printf("size %1.0f\n", summary[1])
printf("trace %.6f\n", summary[2])
printf("sum %.6f\n", summary[3])
printf("corners %.6f %.6f %.6f\n", summary[4], summary[5], summary[6])
end
