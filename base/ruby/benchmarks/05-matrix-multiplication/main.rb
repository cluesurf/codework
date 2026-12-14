if ARGV.length < 1
  warn 'Usage: main.rb <input_file>'
  exit 1
end

tokens = File.read(ARGV[0]).split
size = tokens[0].to_i
count = size * size

left = tokens[1, count].map(&:to_f)
right = tokens[1 + count, count].map(&:to_f)
right_rows = Array.new(size) { |k| right[k * size, size] }

product_rows = Array.new(size)
row = 0
while row < size
  left_offset = row * size
  product_row = Array.new(size, 0.0)
  inner = 0
  while inner < size
    scale = left[left_offset + inner]
    if scale != 0.0
      b_row = right_rows[inner]
      col = 0
      while col < size
        product_row[col] += scale * b_row[col]
        col += 1
      end
    end
    inner += 1
  end
  product_rows[row] = product_row
  row += 1
end

trace = 0.0
total = 0.0
i = 0
while i < size
  r = product_rows[i]
  trace += r[i]
  j = 0
  while j < size
    total += r[j]
    j += 1
  end
  i += 1
end

mid = size / 2
puts "size #{size}"
puts format('trace %.6f', trace)
puts format('sum %.6f', total)
puts format('corners %.6f %.6f %.6f', product_rows[0][0], product_rows[mid][mid], product_rows[size - 1][size - 1])
