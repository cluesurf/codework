module [Node]

Node : [Node Str (List I64)]

first : Node
first = Node("a", [1, 2])

second : Node
second = Node("a", [1, 2])

different : Node
different = Node("a", [1, 3])

expect first == second
expect first != different
