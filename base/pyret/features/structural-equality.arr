data Node:
  | node(label :: String, children :: List<Number>)
end

left = node("a", [list: 1, 2])
right = node("a", [list: 1, 2])

check:
  (left == right) is true
end
