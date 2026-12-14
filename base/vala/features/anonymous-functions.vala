delegate int IntTransform (int value);

IntTransform make_adder (int step) {
    return (value) => value + step;
}

void main () {
    var add_five = make_adder (5);
    var add_ten = make_adder (10);
    print ("%d %d\n", add_five (7), add_ten (3));
}
