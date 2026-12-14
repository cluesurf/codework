import core.atomic : atomicLoad, atomicStore, MemoryOrder;
import core.thread : Thread;
import std.stdio : writeln;

shared int payload = 0;
shared bool ready = false;

void main() {
    auto producer = new Thread({
        atomicStore!(MemoryOrder.raw)(payload, 42);
        atomicStore!(MemoryOrder.rel)(ready, true);
    });
    producer.start();

    while (!atomicLoad!(MemoryOrder.acq)(ready)) {}
    int observed = atomicLoad!(MemoryOrder.raw)(payload);
    producer.join();
    writeln(observed);
}
