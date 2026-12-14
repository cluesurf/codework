// 05-matrix-multiplication in ManiT (dense row-major f64 / t27f matrix product)

struct MatrixSummary {
    size: int,
    trace: f64,
    total_sum: f64,
    corner_first: f64,
    corner_middle: f64,
    corner_last: f64,
}

fn multiply_matrices(size: int, matrix_a: [f64], matrix_b: [f64]) -> MatrixSummary {
    let cell_count = size * size;
    let mut product: [f64] = [];
    let mut init = 0;
    while init < cell_count {
        product.push(0.0);
        init = init + 1;
    }

    let mut row = 0;
    while row < size {
        let row_offset = row * size;
        let mut pivot = 0;
        while pivot < size {
            let factor = matrix_a[row_offset + pivot];
            let b_offset = pivot * size;
            let mut column = 0;
            while column < size {
                product[row_offset + column] =
                    product[row_offset + column] + factor * matrix_b[b_offset + column];
                column = column + 1;
            }
            pivot = pivot + 1;
        }
        row = row + 1;
    }

    let mut trace: f64 = 0.0;
    let mut index = 0;
    while index < size {
        trace = trace + product[index * size + index];
        index = index + 1;
    }

    let mut total_sum: f64 = 0.0;
    let mut cell = 0;
    while cell < cell_count {
        total_sum = total_sum + product[cell];
        cell = cell + 1;
    }

    let middle = size / 2;
    return MatrixSummary {
        size: size,
        trace: trace,
        total_sum: total_sum,
        corner_first: product[0],
        corner_middle: product[middle * size + middle],
        corner_last: product[(size - 1) * size + (size - 1)],
    };
}
