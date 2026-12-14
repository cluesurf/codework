record Node, label : String, values : Array(Int32)

left = Node.new("a", [1, 2])
right = Node.new("a", [1, 2])
other = Node.new("a", [1, 3])

puts left == right
puts left == other
