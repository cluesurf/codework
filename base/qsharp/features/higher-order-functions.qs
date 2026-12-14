namespace Example {
    function ApplyTwice(transform : Int -> Int, value : Int) : Int {
        return transform(transform(value));
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        let plusSix = ApplyTwice(x -> x + 3, 4);
        let timesFour = ApplyTwice(x -> x * 2, 3);
        return (plusSix, timesFour);
    }
}
