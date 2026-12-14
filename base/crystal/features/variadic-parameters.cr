def sum_all(*values : Int32) : Int32
  total = 0
  values.each { |value| total += value }
  total
end

puts sum_all(1, 2, 3, 4)
puts sum_all
