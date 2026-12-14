namespace Example {
    newtype Point = (X : Int, Y : Int);

    @EntryPoint()
    function Main() : (Int, Int, String, Int) {
        let point = Point(3, 4);
        let (x, y) = point!;
        let (name, score) = ("Ada", 42);
        return (x, y, name, score);
    }
}
