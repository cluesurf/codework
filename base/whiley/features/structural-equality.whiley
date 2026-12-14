type string is int[]
type Node is {string label, int[] items}

function nodesMatch() -> (bool):
    Node first = {label: "a", items: [1, 2]}
    Node second = {label: "a", items: [1, 2]}
    return first == second

public export method test():
    assume nodesMatch()
