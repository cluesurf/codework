class IncrementDemo extends Object;

function int Run() {
    local int Counter, Before, After;
    Counter = 5;
    Before = Counter++; // Before = 5, Counter = 6
    After = ++Counter;  // Counter = 7, After = 7
    return Before + After + Counter;
}
