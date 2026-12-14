[CCode (has_target = false)]
delegate int IntOperation (int value);

int add_one (int value) {
    return value + 1;
}

int square (int value) {
    return value * value;
}

int apply_all (IntOperation[] operations, int initial) {
    int current = initial;
    foreach (var operation in operations) {
        current = operation (current);
    }
    return current;
}

void main () {
    IntOperation[] operations = { add_one, square };
    print ("%d\n", apply_all (operations, 3));
}
