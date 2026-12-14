def odd_square_sum(items : Array(Int32)) : Int32
  items.each.select(&.odd?).map { |n| n * n }.sum
end

puts odd_square_sum([1, 2, 3, 4, 5])
