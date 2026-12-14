/* Dense i-k-j matrix multiplication in ooREXX */
::routine multiply_matrices public
  signal on novalue
  numeric digits 17
  use strict arg n, a, b

  total = n * n
  c = .array~new(total)
  do idx = 1 to total
    c[idx] = 0
  end

  do i = 0 to n - 1
    row_i = i * n
    do k = 0 to n - 1
      aik = a[row_i + k + 1]
      row_k = k * n
      do j = 0 to n - 1
        pos = row_i + j + 1
        c[pos] = c[pos] + aik * b[row_k + j + 1]
      end
    end
  end

  trace_val = 0
  sum_val = 0
  do i = 0 to n - 1
    trace_val = trace_val + c[i * n + i + 1]
    row_i = i * n
    do j = 0 to n - 1
      sum_val = sum_val + c[row_i + j + 1]
    end
  end

  mid = n % 2
  return .array~of(n, trace_val, sum_val, c[1], c[mid * n + mid + 1], c[total])

::routine format_fixed6 public
  numeric digits 17
  use strict arg val
  return strip(format(val, , 6))
