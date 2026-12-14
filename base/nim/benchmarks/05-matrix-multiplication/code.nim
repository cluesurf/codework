type
  MatrixSummary* = object
    size*: int
    trace*: float64
    total*: float64
    first*: float64
    center*: float64
    last*: float64

proc multiplyMatrices*(n: int, a, b: seq[float64]): MatrixSummary =
  let count = n * n
  var c = newSeq[float64](count)
  for i in 0 ..< n:
    let iRow = i * n
    for k in 0 ..< n:
      let aik = a[iRow + k]
      if aik != 0.0:
        let kRow = k * n
        for j in 0 ..< n:
          c[iRow + j] += aik * b[kRow + j]

  var trace = 0.0
  for i in 0 ..< n:
    trace += c[i * n + i]

  var total = 0.0
  for v in c:
    total += v

  let mid = n div 2
  MatrixSummary(
    size: n,
    trace: trace,
    total: total,
    first: c[0],
    center: c[mid * n + mid],
    last: c[count - 1]
  )
