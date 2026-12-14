namespace Example {
    import Std.Diagnostics.Fact;

    function Add(a : Int, b : Int) : Int {
        return a + b;
    }

    @Test()
    function TestAddsIntegers() : Unit {
        Fact(Add(2, 3) == 5, "expected 2 + 3 == 5");
    }
}
