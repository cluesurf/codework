def sum_even_range(start : Int32, stop : Int32, stride : Int32) : Int32
  (start..stop).step(stride).sum
end

puts sum_even_range(2, 10, 2)
