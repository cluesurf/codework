def sum_positive(items : Array(Int32)) : Int32
  total = 0
  items.each do |item|
    next if item < 0
    total += item
  end
  total
end

puts sum_positive([3, -1, 4, -2, 5])
puts sum_positive([-5, -1])
