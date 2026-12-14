struct MatrixSummary {
    size: i64;
    trace: f64;
    sum: f64;
    c00: f64;
    cmid: f64;
    clast: f64;
}

fn multiply_matrices(n: i64, a: &List<f64>, b: &List<f64>): MatrixSummary {
    var c: List<f64> = List<f64>.filled(n * n, 0.0);

    var i: i64 = 0;
    while i < n {
        const row_a: i64 = i * n;
        var k: i64 = 0;
        while k < n {
            const aik: f64 = a[row_a + k];
            const row_b: i64 = k * n;
            var j: i64 = 0;
            while j < n {
                c[row_a + j] = c[row_a + j] + aik * b[row_b + j];
                j = j + 1;
            }
            k = k + 1;
        }
        i = i + 1;
    }

    var trace: f64 = 0.0;
    var d: i64 = 0;
    while d < n {
        trace = trace + c[d * n + d];
        d = d + 1;
    }

    var total: f64 = 0.0;
    var idx: i64 = 0;
    while idx < n * n {
        total = total + c[idx];
        idx = idx + 1;
    }

    const mid: i64 = n / 2;
    return MatrixSummary{
        size: n,
        trace: trace,
        sum: total,
        c00: c[0],
        cmid: c[mid * n + mid],
        clast: c[(n - 1) * n + (n - 1)],
    };
}
