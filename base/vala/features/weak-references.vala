class Node : Object {
    public string label { get; construct; }

    public Node (string label) {
        Object (label: label);
    }
}

void main () {
    Node? strong_node = new Node ("cache");
    var weak_node = WeakRef (strong_node);

    Node? alive = weak_node.get () as Node;
    print ("before: %s\n", alive != null ? alive.label : "none");
    alive = null;

    strong_node = null;
    Node? upgraded = weak_node.get () as Node;
    print ("after: %s\n", upgraded != null ? upgraded.label : "none");
}
