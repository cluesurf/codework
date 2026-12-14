def inspect_pair(pair)
  case pair
  in [x, y] => whole
    [x + y, whole]
  end
end

p inspect_pair([3, 7])
p inspect_pair([0, 5])
