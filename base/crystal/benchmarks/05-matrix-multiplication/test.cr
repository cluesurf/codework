require "./code"

if ARGV.size < 1
  STDERR.puts "Usage: test.cr <input_file>"
  exit 1
end

tokens = File.read(ARGV[0]).split
size = tokens[0].to_i
count = size * size

a = Slice(Float64).new(count) { |i| tokens[1 + i].to_f64 }
b = Slice(Float64).new(count) { |i| tokens[1 + count + i].to_f64 }

summary = multiply_matrices(size, a, b)
puts "size #{summary.size}"
puts sprintf("trace %.6f", summary.trace)
puts sprintf("sum %.6f", summary.total)
puts sprintf("corners %.6f %.6f %.6f", summary.first, summary.center, summary.last)
