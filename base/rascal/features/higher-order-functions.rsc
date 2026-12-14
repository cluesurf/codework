module HigherOrder

int applyTwice(int(int) fn, int start) = fn(fn(start));

int runTwice() {
    return applyTwice(int(int x) { return x + 3; }, 4);
}
