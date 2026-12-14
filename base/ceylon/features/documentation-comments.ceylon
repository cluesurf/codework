"Doubles the given integer [[n]] and returns `2 * n`."
shared Integer double(
    "The integer input to double."
    Integer n) {
    return n * 2;
}

shared void run() {
    print(double(6));
}
