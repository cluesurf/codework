def ends_sum(items)
  case items
  in []
    0
  in [only]
    only
  in [first, *_middle, last]
    first + last
  end
end

puts ends_sum([10, 20, 30, 5])
puts ends_sum([9])
puts ends_sum([])
