namespace Example {
    /// # Summary
    /// Multiplies an integer by two.
    ///
    /// # Input
    /// ## n
    /// Integer value to double.
    ///
    /// # Output
    /// The product `2 * n`.
    function DoubleValue(n : Int) : Int {
        return 2 * n;
    }

    @EntryPoint()
    function Main() : Int {
        return DoubleValue(6);
    }
}
