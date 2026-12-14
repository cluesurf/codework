namespace Example {
    import Std.Arrays.Mapped;

    @EntryPoint()
    function Main() : Int {
        let numbers = [1, 2, 3];
        let doubled = Mapped(x -> x * 2, numbers);
        mutable total = 0;
        for value in doubled {
            set total += value;
        }
        return total;
    }
}
