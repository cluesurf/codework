namespace Example {
    // Q# supports the L suffix for arbitrary-precision BigInt literals,
    // while Int is fixed 64-bit signed and Double is 64-bit IEEE-754.
    @EntryPoint()
    function Main() : (Int, BigInt, Double) {
        let small : Int = 255;
        let wide : BigInt = 1_000L;
        let ratio : Double = 0.5;
        return (small, wide, ratio);
    }
}
