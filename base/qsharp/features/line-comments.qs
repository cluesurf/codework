namespace Example {
    // Multiplies the input integer by two.
    function DoubleValue(n : Int) : Int {
        return 2 * n; // multiply n by 2 before returning
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        return (DoubleValue(6), DoubleValue(-3));
    }
}
