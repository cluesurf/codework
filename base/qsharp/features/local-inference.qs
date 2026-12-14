namespace Example {
    function Summarize() : Int {
        let count = 42;
        let scores = [1.5, 2.5];
        return count + Length(scores);
    }

    @EntryPoint()
    function Main() : Int {
        return Summarize();
    }
}
