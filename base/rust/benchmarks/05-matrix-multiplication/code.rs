pub struct MatrixSummary {
    pub size: usize,
    pub trace: f64,
    pub sum: f64,
    pub corners: [f64; 3],
}

pub fn multiply_matrices(n: usize, a: &[f64], b: &[f64]) -> MatrixSummary {
    let count = n * n;
    let mut c = vec![0.0_f64; count];
    for i in 0..n {
        let i_row = i * n;
        for k in 0..n {
            let aik = a[i_row + k];
            let k_row = k * n;
            let c_row = &mut c[i_row..i_row + n];
            let b_row = &b[k_row..k_row + n];
            for j in 0..n {
                c_row[j] += aik * b_row[j];
            }
        }
    }

    let mut trace = 0.0_f64;
    for i in 0..n {
        trace += c[i * n + i];
    }
    let mut sum = 0.0_f64;
    for &v in &c {
        sum += v;
    }

    let mid = n / 2;
    MatrixSummary {
        size: n,
        trace,
        sum,
        corners: [c[0], c[mid * n + mid], c[count - 1]],
    }
}
