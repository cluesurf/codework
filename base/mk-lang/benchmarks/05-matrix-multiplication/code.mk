export struct MatrixSummary {
    trace: f64
    sum: f64
    c0: f64
    cm: f64
    cl: f64
}

export MultiplyMatrices(alloc: &Allocator, size: i64, left: &[f64], right: &[f64]): AllocError![]f64 {
    var out = try alloc.AllocSlice<f64>(size * size, 0.0)
    var i: i64 = 0
    while i < size {
        let rowA = i * size
        let rowC = i * size
        var k: i64 = 0
        while k < size {
            let aik = left[rowA + k]
            let rowB = k * size
            var j: i64 = 0
            while j < size {
                out[rowC + j] += aik * right[rowB + j]
                j += 1
            }
            k += 1
        }
        i += 1
    }
    return out
}

export SummarizeMatrix(size: i64, mat: &[f64]): MatrixSummary {
    var trace: f64 = 0.0
    var total: f64 = 0.0
    var i: i64 = 0
    while i < size {
        trace += mat[i * size + i]
        let row = i * size
        var j: i64 = 0
        while j < size {
            total += mat[row + j]
            j += 1
        }
        i += 1
    }
    let mid = size / 2
    return MatrixSummary{
        trace: trace,
        sum: total,
        c0: mat[0],
        cm: mat[mid * size + mid],
        cl: mat[(size - 1) * size + (size - 1)],
    }
}
