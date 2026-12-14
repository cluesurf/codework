import core.thread : Thread;
import std.stdio : writeln;

// Module-level variables in D are thread-local by default.
int counter = 0;

void main() {
    int resultA = 0;
    int resultB = 0;

    auto threadA = new Thread({
        foreach (_; 0 .. 3) counter++;
        resultA = counter;
    });
    auto threadB = new Thread({
        foreach (_; 0 .. 7) counter++;
        resultB = counter;
    });

    threadA.start();
    threadB.start();
    threadA.join();
    threadB.join();
    writeln(resultA, " ", resultB, " ", counter);
}
