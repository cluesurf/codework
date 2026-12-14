namespace Example {
    function SecondValue<'A, 'B>(pair : ('A, 'B)) : 'B {
        let (_, second) = pair;
        return second;
    }

    @EntryPoint()
    function Main() : (Int, String) {
        return (SecondValue((10, 42)), SecondValue(("skip", "keep")));
    }
}
