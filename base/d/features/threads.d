import core.thread : Thread;
import std.algorithm : sum;
import std.stdio : writeln;

int threadedSum(const(int)[] left, const(int)[] right) {
    int leftTotal = 0;
    int rightTotal = 0;

    auto first = new Thread({ leftTotal = left.sum; });
    auto second = new Thread({ rightTotal = right.sum; });
    first.start();
    second.start();
    first.join();
    second.join();
    return leftTotal + rightTotal;
}

void main() {
    writeln(threadedSum([1, 2, 3], [4, 5, 6]));
}
