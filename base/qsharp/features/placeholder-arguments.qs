namespace Example {
    import Std.Arrays.Mapped;

    function Add(left : Int, right : Int) : Int {
        return left + right;
    }

    function Subtract(left : Int, right : Int) : Int {
        return left - right;
    }

    @EntryPoint()
    function Main() : (Int[], Int) {
        let increment = Add(_, 1);
        let difference = Subtract(_, _);
        return (Mapped(increment, [1, 2, 3]), difference(10, 4));
    }
}
