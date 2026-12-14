import std.stdio : writeln;

struct Node {
    string label;
    int[] children;
}

void main() {
    auto first = Node("a", [1, 2].dup);
    auto second = Node("a", [1, 2].dup);
    auto third = Node("a", [1, 3].dup);
    writeln(first == second, " ", first == third);
}
