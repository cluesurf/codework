import std.stdio : writeln;

class Queue {
    protected int[] items;
    protected size_t previousSize;

    size_t size() const {
        return items.length;
    }

    void push(int x)
    in (x > 0)
    out (; items.length == previousSize + 1) {
        previousSize = items.length;
        items ~= x;
    }
}

class ZeroQueue : Queue {
    override void push(int x)
    in (x >= 0)
    out (; items[$ - 1] == x) {
        previousSize = items.length;
        items ~= x;
    }
}

void main() {
    auto queue = new ZeroQueue();
    queue.push(0);
    queue.push(5);
    writeln(queue.size());
}
