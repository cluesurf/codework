Integer lineTotal(Integer unitPrice, Integer quantity)
        => unitPrice * quantity;

shared void run() {
    Integer total = lineTotal(15, 3);
    // lineTotal("15", 3); // Compile-time type error: String is not Integer
    print(total);
}
