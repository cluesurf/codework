class Node {
    label = null;
    constructor(label) { this.label = label; }
}

local strong = Node("cache");
local weakNode = strong.weakref();
strong = null;
print((weakNode.ref() == null) + "\n");
