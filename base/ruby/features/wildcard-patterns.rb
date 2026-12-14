def middle(triple)
  case triple
  in [_, value, _]
    value
  end
end

puts middle([1, 42, 9])
puts middle(["a", "b", "c"])
