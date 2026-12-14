// Authored from upstream Goose documentation awaiting maintainer execution verification.
// Dense square f64 matrix multiplication in cache-friendly i-k-j order.

struct MatrixSummary {
    size: i64,
    trace: f64,
    sum: f64,
    corner_first: f64,
    corner_mid: f64,
    corner_last: f64,
}

fn multiply_matrices(size: i64, matrix_a: f64[:], matrix_b: f64[:]) -> MatrixSummary {
    let total = size * size;
    var matrix_c: f64[>..] = [];
    for _ in 0..total {
        matrix_c.push(0.0);
    }

    for i in 0..size {
        let row_a = i * size;
        let row_c = i * size;
        for k in 0..size {
            let a_ik = matrix_a[row_a + k];
            let row_b = k * size;
            for j in 0..size {
                matrix_c[row_c + j] = matrix_c[row_c + j] + a_ik * matrix_b[row_b + j];
            }
        }
    }

    var trace: f64 = 0.0;
    for i in 0..size {
        trace = trace + matrix_c[i * size + i];
    }

    var sum: f64 = 0.0;
    for idx in 0..total {
        sum = sum + matrix_c[idx];
    }

    let mid = size / 2;
    return MatrixSummary {
        size,
        trace,
        sum,
        matrix_c[0],
        matrix_c[mid * size + mid],
        matrix_c[(size - 1) * size + (size - 1)],
    };
}
