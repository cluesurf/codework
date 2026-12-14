namespace Example {
    function MakeAdder(step : Int) : Int -> Int {
        return value -> value + step;
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        let addFive = MakeAdder(5);
        let addTen = MakeAdder(10);
        return (addFive(7), addTen(3));
    }
}
