namespace Example {
    function InvokeWithShadow(callback : Int -> Int) : Int {
        let baseValue = 100;
        return callback(5);
    }

    @EntryPoint()
    function Main() : Int {
        let baseValue = 10;
        let addBase = x -> x + baseValue;
        return InvokeWithShadow(addBase);
    }
}
