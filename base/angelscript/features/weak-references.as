// Uses AngelScript's standard weakref add-on
class Node {
    string label;
    Node(const string &in label) { this.label = label; }
}

void main() {
    Node@ strong = Node("cache");
    weakref<Node> weakNode(strong);
    @strong = null;
    Node@ upgraded = weakNode.get();
    print((upgraded is null ? "reclaimed" : upgraded.label) + "\n");
}
