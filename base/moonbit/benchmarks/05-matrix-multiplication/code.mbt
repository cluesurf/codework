pub struct MatmulSummary {
  trace : Double
  sum : Double
  c00 : Double
  cmid : Double
  clast : Double
}

pub fn matmul_and_summarize(
  n : Int,
  a : FixedArray[Double],
  b : FixedArray[Double],
) -> MatmulSummary {
  let count = n * n
  let c = FixedArray::make(count, 0.0)

  for i = 0; i < n; i = i + 1 {
    let i_row = i * n
    for k = 0; k < n; k = k + 1 {
      let aik = a[i_row + k]
      let k_row = k * n
      for j = 0; j < n; j = j + 1 {
        c[i_row + j] = c[i_row + j] + aik * b[k_row + j]
      }
    }
  }

  let mut trace = 0.0
  for i = 0; i < n; i = i + 1 {
    trace = trace + c[i * n + i]
  }

  let mut sum = 0.0
  for i = 0; i < count; i = i + 1 {
    sum = sum + c[i]
  }

  let mid = n / 2
  { trace, sum, c00: c[0], cmid: c[mid * n + mid], clast: c[count - 1] }
}
