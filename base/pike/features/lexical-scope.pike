int base = 10;

int add_base(int value) {
    return value + base;
}

int call_with_local_shadow() {
    int base = 100;
    return add_base(5);
}

int main() {
    write("%d\n", call_with_local_shadow());
    return 0;
}
