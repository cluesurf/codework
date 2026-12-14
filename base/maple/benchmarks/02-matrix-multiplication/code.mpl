MatrixMultiplySummary := proc(matrix_a::Matrix, matrix_b::Matrix)
    local dimension, matrix_c, trace_val, total_sum, mid_index, i, j;
    dimension := LinearAlgebra:-RowDimension(matrix_a);
    matrix_c := matrix_a . matrix_b;
    trace_val := evalf(LinearAlgebra:-Trace(matrix_c));
    total_sum := 0.0;
    for i from 1 to dimension do
        for j from 1 to dimension do
            total_sum := total_sum + evalf(matrix_c[i, j]);
        end do;
    end do;
    mid_index := iquo(dimension, 2) + 1;
    return [
        dimension,
        trace_val,
        total_sum,
        evalf(matrix_c[1, 1]),
        evalf(matrix_c[mid_index, mid_index]),
        evalf(matrix_c[dimension, dimension])
    ];
end proc:
