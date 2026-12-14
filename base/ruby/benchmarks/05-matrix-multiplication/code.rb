def multiply_matrices(size, left, right)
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

  product_rows
end

def summarize_matrix(size, product_rows)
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
  corners = [product_rows[0][0], product_rows[mid][mid], product_rows[size - 1][size - 1]]
  [trace, total, corners]
end
