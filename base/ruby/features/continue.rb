def sum_positive(items)
  total = 0
  items.each do |value|
    next if value < 0
    total += value
  end
  total
end

puts sum_positive([3, -1, 4, -2, 5])
puts sum_positive([-5, -1])
