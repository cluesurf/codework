namespace Example {
    function Clamp(value : Int, low : Int, high : Int) : Int {
        if value < low {
            return low;
        } elif value > high {
            return high;
        } else {
            return value;
        }
    }

    @EntryPoint()
    function Main() : (Int, Int, Int) {
        return (Clamp(15, 0, 10), Clamp(-3, 0, 10), Clamp(7, 0, 10));
    }
}
