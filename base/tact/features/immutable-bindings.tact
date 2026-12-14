const PORT: Int = 8080;

fun nextPort(): Int {
    let next: Int = PORT + 1;
    // Reassigning `PORT = 9090;` is a compile-time error because `const` is immutable
    return next;
}
