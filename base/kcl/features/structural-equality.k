schema Node:
    name: str
    children: [int]

first = Node { name = "a", children = [1, 2] }
second = Node { name = "a", children = [1, 2] }
different = Node { name = "a", children = [1, 3] }

assert first == second
assert first != different
