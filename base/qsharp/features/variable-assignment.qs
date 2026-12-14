namespace Example {
    @EntryPoint()
    function Main() : Int {
        mutable score = 10;
        set score = score + 15;
        set score = 40;
        return score;
    }
}
