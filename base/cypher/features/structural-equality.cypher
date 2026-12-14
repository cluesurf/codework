WITH { tag: "Node", label: "a", items: [1, 2] } AS leftNode,
     { tag: "Node", label: "a", items: [1, 2] } AS rightNode
RETURN leftNode = rightNode AS structurallyEqual;
