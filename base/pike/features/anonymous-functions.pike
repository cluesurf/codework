function(int:int) make_adder(int step) {
    return lambda(int value) {
        return value + step;
    };
}

int main() {
    function(int:int) add_five = make_adder(5);
    write("%d %d\n", add_five(7), make_adder(10)(3));
    return 0;
}
