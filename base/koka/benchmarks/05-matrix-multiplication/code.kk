import std/num/float64

pub noinline fun multiply-and-summarize(n : int, a : vector<float64>, b : vector<float64>) : exn (float64, float64, float64, float64, float64)
  val count = n * n
  var c := vector(count, 0.0)
  for(0, n - 1) fn(i)
    val i-row = i * n
    for(0, n - 1) fn(k)
      val aik = a[i-row + k]
      val k-row = k * n
      for(0, n - 1) fn(j)
        val idx = i-row + j
        c[idx] := c[idx] + aik * b[k-row + j]

  var trace := 0.0
  for(0, n - 1) fn(i)
    trace := trace + c[i * n + i]

  var total-sum := 0.0
  for(0, count - 1) fn(i)
    total-sum := total-sum + c[i]

  val mid = n / 2
  (trace, total-sum, c[0], c[mid * n + mid], c[count - 1])
