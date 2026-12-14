from std.collections import List


@fieldwise_init
struct Node(Copyable, Movable, Equatable):
    var label: String
    var children: List[Int]

    fn __eq__(self, other: Self) -> Bool:
        if self.label != other.label or len(self.children) != len(other.children):
            return False
        for index in range(len(self.children)):
            if self.children[index] != other.children[index]:
                return False
        return True


fn main():
    var left = Node("a", [1, 2])
    var right = Node("a", [1, 2])
    var different = Node("a", [1, 3])
    print(left == right)
    print(left == different)
