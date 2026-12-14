mata:
mata clear

real rowvector matrix_multiply_summary(real matrix matrix_a, real matrix matrix_b)
{
    real matrix matrix_c
    real scalar dimension, mid_index, trace_val, total_sum

    dimension = rows(matrix_a)
    matrix_c = matrix_a * matrix_b
    trace_val = trace(matrix_c)
    total_sum = sum(matrix_c)
    mid_index = floor(dimension / 2) + 1

    return((dimension, trace_val, total_sum, matrix_c[1, 1], matrix_c[mid_index, mid_index], matrix_c[dimension, dimension]))
}
end
