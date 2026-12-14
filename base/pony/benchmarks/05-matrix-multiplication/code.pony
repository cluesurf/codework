class val MatrixSummary
  let size: USize
  let trace: F64
  let total_sum: F64
  let c00: F64
  let cmid: F64
  let clast: F64

  new val create(
    size': USize,
    trace': F64,
    total_sum': F64,
    c00': F64,
    cmid': F64,
    clast': F64
  ) =>
    size = size'
    trace = trace'
    total_sum = total_sum'
    c00 = c00'
    cmid = cmid'
    clast = clast'

primitive MatrixMul
  fun multiply(n: USize, a: Array[F64] box, b: Array[F64] box): (MatrixSummary | None) =>
    let count = n * n
    let c = Array[F64].init(0.0, count)
    try
      var i: USize = 0
      while i < n do
        let i_row = i * n
        var k: USize = 0
        while k < n do
          let aik = a(i_row + k)?
          let k_row = k * n
          var j: USize = 0
          while j < n do
            let c_idx = i_row + j
            c(c_idx)? = c(c_idx)? + (aik * b(k_row + j)?)
            j = j + 1
          end
          k = k + 1
        end
        i = i + 1
      end

      var trace: F64 = 0.0
      i = 0
      while i < n do
        trace = trace + c((i * n) + i)?
        i = i + 1
      end

      var total_sum: F64 = 0.0
      var idx: USize = 0
      while idx < count do
        total_sum = total_sum + c(idx)?
        idx = idx + 1
      end

      let mid = n / 2
      MatrixSummary(n, trace, total_sum, c(0)?, c((mid * n) + mid)?, c(count - 1)?)
    else
      None
    end
