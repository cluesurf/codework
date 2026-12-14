namespace Example {
    import Std.Diagnostics.Fact;

    function PositiveRatio(numerator : Int, denominator : Int) : Int {
        Fact(denominator > 0, "denominator must be positive");
        return numerator / denominator;
    }

    @EntryPoint()
    function Main() : Int {
        return PositiveRatio(10, 2);
    }
}
