namespace Example {
    import Std.Math.IsNaN;

    function CircleArea(radius : Double) : Double {
        return 3.141592653589793 * radius * radius;
    }

    @EntryPoint()
    function Main() : (Double, Double, Bool) {
        let area = CircleArea(2.5);
        let inf = 1.0 / 0.0;
        let nan = 0.0 / 0.0;
        return (area, inf, IsNaN(nan));
    }
}
