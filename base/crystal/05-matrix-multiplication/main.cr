if ARGV.size < 1
  STDERR.puts "Usage: main.cr <input_file>"
  exit 1
end

tokens = File.read(ARGV[0]).split
size = tokens[0].to_i
count = size * size

a = Slice(Float64).new(count) { |i| tokens[1 + i].to_f64 }
b = Slice(Float64).new(count) { |i| tokens[1 + count + i].to_f64 }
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
puts "size #{size}"
puts sprintf("trace %.6f", trace)
puts sprintf("sum %.6f", total)
puts sprintf("corners %.6f %.6f %.6f", c[0], c[mid * size + mid], c[count - 1])
