import std.stdio : writeln;

class Node {
    int value;

    this(int value) {
        this.value = value;
    }

    override bool opEquals(Object other) {
        if (auto node = cast(Node) other) {
            return value == node.value;
        }
        return false;
    }
}

void main() {
    auto first = new Node(1);
    auto second = new Node(1);
    auto same = first;
    writeln(first == second, " ", first is same, " ", first is second);
}
