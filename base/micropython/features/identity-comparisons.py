class Node:
    def __init__(self, value):
        self.value = value

    def __eq__(self, other):
        return isinstance(other, Node) and self.value == other.value


def is_same_identity(left, right):
    return left is right


first = Node(1)
second = Node(1)
same = first
print(first == second, is_same_identity(first, second))
print(first == same, is_same_identity(first, same))
