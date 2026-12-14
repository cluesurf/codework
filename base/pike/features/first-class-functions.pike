int add_one(int value) {
    return value + 1;
}

int square(int value) {
    return value * value;
}

int apply_all(array(function(int:int)) operations, int value) {
    foreach (operations, function(int:int) operation) {
        value = operation(value);
    }
    return value;
}

int main() {
    array(function(int:int)) pipeline = ({ add_one, square });
    write("%d\n", apply_all(pipeline, 3));
    return 0;
}
