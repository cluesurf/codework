Node = Struct.new(:value)

first = Node.new(1)
second = Node.new(1)
same = first

puts first == second
puts first.equal?(same)
puts first.equal?(second)
