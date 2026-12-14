namespace Example {
    @EntryPoint()
    function Main() : (String, Int) {
        let pioneer = ("Ada", 1843);
        let (first, second) = pioneer;
        return (first, second);
    }
}
