import core.thread : Fiber;
import std.stdio : writeln;

string[] runTwoStepFiber() {
    string current;
    auto fiber = new Fiber({
        current = "step1";
        Fiber.yield();
        current = "step2";
        Fiber.yield();
    });

    string[] collected;
    fiber.call();
    collected ~= current;
    fiber.call();
    collected ~= current;
    return collected;
}

void main() {
    writeln(runTwoStepFiber());
}
