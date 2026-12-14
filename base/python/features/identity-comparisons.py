from dataclasses import dataclass


@dataclass
class Node:
    value: int


first = Node(1)
second = Node(1)
same = first

print(first == second, first is second)
print(first == same, first is same)
