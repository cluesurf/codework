require_relative 'code'

if ARGV.length < 1
  warn 'Usage: test.rb <input_file>'
  exit 1
end

tokens = File.read(ARGV[0]).split
size = tokens[0].to_i
count = size * size

left = tokens[1, count].map(&:to_f)
right = tokens[1 + count, count].map(&:to_f)

product_rows = multiply_matrices(size, left, right)
trace, total, corners = summarize_matrix(size, product_rows)

puts "size #{size}"
puts format('trace %.6f', trace)
puts format('sum %.6f', total)
puts format('corners %.6f %.6f %.6f', corners[0], corners[1], corners[2])
