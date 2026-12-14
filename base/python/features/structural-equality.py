from dataclasses import dataclass


@dataclass
class Node:
    label: str
    values: list[int]


first = Node("a", [1, 2])
second = Node("a", [1, 2])
different = Node("a", [1, 3])

print(first == second)
print(first is second)
print(first == different)
