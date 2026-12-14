def compare_pair(pair)
  case pair
  in [x, y] if x == y
    "equal"
  in [x, y] if x > y
    "greater"
  in [x, y]
    "less"
  end
end

puts compare_pair([3, 3])
puts compare_pair([5, 2])
puts compare_pair([1, 4])
