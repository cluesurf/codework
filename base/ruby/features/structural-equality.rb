Node = Struct.new(:label, :values)

first = Node.new("a", [1, 2])
second = Node.new("a", [1, 2])
different = Node.new("a", [1, 3])

puts first == second
puts first.equal?(second)
puts first == different
