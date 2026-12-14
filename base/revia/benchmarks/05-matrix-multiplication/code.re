re 0.1 compact
// Authored from upstream Revia documentation awaiting maintainer execution verification.
// Dense square floating-point matrix multiplication in row-major i-k-j order.

unit @matrix_multiplication

type @MatrixSummary = record {
  size: int,
  trace: float64,
  sum: float64,
  corner_first: float64,
  corner_mid: float64,
  corner_last: float64
}

fn @multiply_matrices(%size: int, %matrix_a: list<float64>, %matrix_b: list<float64>) -> @MatrixSummary {
  %total = %size * %size
  %matrix_c = list.fill(%total, 0.0)

  %i = 0
  loop while %i < %size {
    %row_a = %i * %size
    %row_c = %i * %size
    %k = 0
    loop while %k < %size {
      %a_ik = list.get(%matrix_a, %row_a + %k)
      %row_b = %k * %size
      %j = 0
      loop while %j < %size {
        %prev = list.get(%matrix_c, %row_c + %j)
        %b_kj = list.get(%matrix_b, %row_b + %j)
        %matrix_c = list.set(%matrix_c, %row_c + %j, %prev + %a_ik * %b_kj)
        %j = %j + 1
      }
      %k = %k + 1
    }
    %i = %i + 1
  }

  %trace = 0.0
  %d = 0
  loop while %d < %size {
    %trace = %trace + list.get(%matrix_c, %d * %size + %d)
    %d = %d + 1
  }

  %sum = 0.0
  %idx = 0
  loop while %idx < %total {
    %sum = %sum + list.get(%matrix_c, %idx)
    %idx = %idx + 1
  }

  %mid = %size / 2
  return @MatrixSummary {
    size: %size,
    trace: %trace,
    sum: %sum,
    corner_first: list.get(%matrix_c, 0),
    corner_mid: list.get(%matrix_c, %mid * %size + %mid),
    corner_last: list.get(%matrix_c, (%size - 1) * %size + (%size - 1))
  }
}
