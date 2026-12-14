namespace Example {
    function SquareSum(a : Int, b : Int) : Int {
        // Calling quantum operations like H(q) or M(q) here is a compile error.
        return a * a + b * b;
    }

    @EntryPoint()
    function Main() : Int {
        return SquareSum(3, 4);
    }
}
