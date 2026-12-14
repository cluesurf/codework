[Integer*] evenSquares(Range<Integer> span)
        => [for (n in span) if (n % 2 == 0) n * n];

shared void run() {
    print(evenSquares(1..10));
}
