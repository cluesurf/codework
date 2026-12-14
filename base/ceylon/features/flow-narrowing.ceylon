Integer measure(String|Integer item) {
    if (is String item) {
        return item.size;
    } else {
        return item;
    }
}

shared void run() {
    print(measure("ada"));
    print(measure(42));
}
