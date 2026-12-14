def sum_even_range(start_value, end_value, step_size)
  (start_value..end_value).step(step_size).sum
end

puts sum_even_range(2, 10, 2)
