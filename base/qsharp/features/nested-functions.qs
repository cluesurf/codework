namespace Example {
    import Std.Math.Sqrt;

    function Hypotenuse(width : Double, height : Double) : Double {
        function Square(value : Double) : Double {
            return value * value;
        }
        return Sqrt(Square(width) + Square(height));
    }

    @EntryPoint()
    function Main() : (Double, Double) {
        return (Hypotenuse(3.0, 4.0), Hypotenuse(5.0, 12.0));
    }
}
