namespace Example {
    function SumMiddleSlice() : Int {
        let items = [10, 20, 30, 40, 50];
        let middle = items[1..3];
        mutable total = 0;
        for value in middle {
            set total += value;
        }
        return total;
    }

    @EntryPoint()
    function Main() : Int {
        return SumMiddleSlice();
    }
}
