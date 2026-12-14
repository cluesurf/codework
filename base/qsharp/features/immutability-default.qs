namespace Example {
    @EntryPoint()
    function Main() : (Int, Int, Int) {
        let baseValue = 10;
        let nextValue = baseValue + 5;
        // set baseValue = 20; // compile error: immutable binding

        mutable count = 0;
        set count += 1;
        set count += 1;
        return (baseValue, nextValue, count);
    }
}
