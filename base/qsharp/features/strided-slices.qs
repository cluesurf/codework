namespace Example {
    function EverySecond(numbers : Int[]) : Int[] {
        return numbers[1..2..6];
    }

    @EntryPoint()
    function Main() : Int[] {
        return EverySecond([0, 1, 2, 3, 4, 5, 6, 7]);
    }
}
