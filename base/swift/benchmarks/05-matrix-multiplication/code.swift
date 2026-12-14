struct MatrixSummary {
    let size: Int
    let trace: Double
    let sum: Double
    let c00: Double
    let cmid: Double
    let clast: Double
}

func multiplyMatrices(size: Int, left: [Double], right: [Double]) -> MatrixSummary {
    let count = size * size
    var c = [Double](repeating: 0.0, count: count)
    for i in 0..<size {
        let iRow = i * size
        for k in 0..<size {
            let aik = left[iRow + k]
            let kRow = k * size
            for j in 0..<size {
                c[iRow + j] += aik * right[kRow + j]
            }
        }
    }

    var trace = 0.0
    for i in 0..<size {
        trace += c[i * size + i]
    }

    var sum = 0.0
    for idx in 0..<count {
        sum += c[idx]
    }

    let mid = size / 2
    return MatrixSummary(
        size: size,
        trace: trace,
        sum: sum,
        c00: c[0],
        cmid: c[mid * size + mid],
        clast: c[count - 1]
    )
}
