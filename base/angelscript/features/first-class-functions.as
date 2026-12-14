funcdef int IntOp(int);

int addOne(int x) { return x + 1; }
int square(int x) { return x * x; }

void main() {
    array<IntOp@> ops = { @addOne, @square };
    int value = 3;
    for (uint i = 0; i < ops.length(); i++) {
        value = ops[i](value);
    }
    print(value + "\n");
}
