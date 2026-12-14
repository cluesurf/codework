Nothing fail(String message) {
    throw Exception(message);
}

Integer requirePositive(Integer n)
        => if (n > 0) then n else fail("Expected positive integer, got ``n``");

shared void run() {
    print(requirePositive(8));
    try {
        print(requirePositive(-1));
    } catch (Exception error) {
        print(error.message);
    }
}
