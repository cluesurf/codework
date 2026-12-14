int apply_twice(function(int:int) operation, int value) {
    return operation(operation(value));
}

int main() {
    int added = apply_twice(lambda(int x) { return x + 3; }, 4);
    int doubled = apply_twice(lambda(int x) { return x * 2; }, 3);
    write("%d %d\n", added, doubled);
    return 0;
}
