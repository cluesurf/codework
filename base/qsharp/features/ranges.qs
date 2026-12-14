namespace Example {
    function SumEvenRange(start : Int, stop : Int, step : Int) : Int {
        mutable total = 0;
        for value in start..step..stop {
            set total += value;
        }
        return total;
    }

    @EntryPoint()
    function Main() : Int {
        return SumEvenRange(2, 10, 2);
    }
}
