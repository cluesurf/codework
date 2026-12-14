struct MatrixSummary
  getter size : Int32
  getter trace : Float64
  getter total : Float64
  getter first : Float64
  getter center : Float64
  getter last : Float64

  def initialize(
    @size : Int32,
    @trace : Float64,
    @total : Float64,
    @first : Float64,
    @center : Float64,
    @last : Float64
  )
  end
end

def multiply_matrices(size : Int32, a : Slice(Float64), b : Slice(Float64)) : MatrixSummary
  count = size * size
  c = Slice(Float64).new(count, 0.0_f64)

  size.times do |row|
    row_offset = row * size
    size.times do |inner|
      aik = a[row_offset + inner]
      next if aik == 0.0

      b_offset = inner * size
      size.times do |col|
        c[row_offset + col] += aik * b[b_offset + col]
      end
    end
  end

  trace = 0.0_f64
  size.times do |i|
    trace += c[i * size + i]
  end

  total = 0.0_f64
  c.each do |v|
    total += v
  end

  mid = size // 2
  MatrixSummary.new(size, trace, total, c[0], c[mid * size + mid], c[count - 1])
end
