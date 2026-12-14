class Node {
    next = null;
}

local a = Node();
local b = Node();
a.next = b;
b.next = a;
local weakA = a.weakref();
a = null;
b = null;
collectgarbage();
print("reclaimed=" + (weakA.ref() == null) + "\n");
