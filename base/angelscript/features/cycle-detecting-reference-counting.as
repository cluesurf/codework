array<string> cycleLog;

class Node {
    string name;
    Node@ next;
    Node(const string &in name) { this.name = name; }
    ~Node() { cycleLog.insertLast(name); }
}

void main() {
    Node@ a = Node("a");
    Node@ b = Node("b");
    @a.next = @b;
    @b.next = @a;
    @a = null;
    @b = null;
    // Host invokes engine->GarbageCollect(asGC_FULL_CYCLE) to break and reclaim the cycle
}
