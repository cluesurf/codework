namespace Example {
    function Halvings(n : Int) : Int {
        mutable current = n;
        mutable steps = 0;
        while current > 1 {
            set current = current / 2;
            set steps += 1;
        }
        return steps;
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        return (Halvings(16), Halvings(1));
    }
}
