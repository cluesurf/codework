int base_value = 10;

int add_base (int x) {
    return x + base_value;
}

int run_caller () {
    int base_value = 100;
    assert (base_value == 100);
    return add_base (5);
}

void main () {
    print ("%d\n", run_caller ());
}
