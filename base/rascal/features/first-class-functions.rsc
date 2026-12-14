module FirstClass

int addOne(int x) = x + 1;
int square(int x) = x * x;

int applyPipeline() {
    list[int(int)] ops = [addOne, square];
    int acc = 3;
    for (int(int) fn <- ops) {
        acc = fn(acc);
    }
    return acc;
}
