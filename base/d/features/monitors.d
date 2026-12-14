import core.sync.condition : Condition;
import core.sync.mutex : Mutex;
import core.thread : Thread;
import std.stdio : writeln;

class BoundedSlot {
    private Condition changed;
    private bool filled = false;
    private int slotValue = 0;

    this() {
        changed = new Condition(new Mutex(this));
    }

    void put(int value) {
        synchronized (this) {
            while (filled) changed.wait();
            slotValue = value;
            filled = true;
            changed.notify();
        }
    }

    int take() {
        synchronized (this) {
            while (!filled) changed.wait();
            int result = slotValue;
            filled = false;
            changed.notify();
            return result;
        }
    }
}

int transferThroughMonitor(int value) {
    auto slot = new BoundedSlot();
    auto producer = new Thread({ slot.put(value); });
    producer.start();
    int received = slot.take();
    producer.join();
    return received;
}

void main() {
    writeln(transferThroughMonitor(99));
}
