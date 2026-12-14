namespace Example {
    import Std.Convert.IntAsBigInt;

    function Factorial(n : Int) : BigInt {
        mutable product = 1L;
        for step in 2..n {
            set product *= IntAsBigInt(step);
        }
        return product;
    }

    @EntryPoint()
    function Main() : (BigInt, BigInt) {
        let twoTo100 = 2L ^ 100;
        let fact30 = Factorial(30);
        return (twoTo100, fact30);
    }
}
