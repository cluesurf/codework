class Token() {}

shared T largest<T>(T first, T second)
        given T satisfies Comparable<T>
        => if (first > second) then first else second;

shared void run() {
    print(largest(7, 12));
    print(largest("apple", "pear"));
    // largest(Token(), Token()); // Compile-time error: Token does not satisfy Comparable
}
