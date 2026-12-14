namespace Stats {
    function Min(a : Int, b : Int) : Int {
        return if a < b { a } else { b };
    }

    function Max(a : Int, b : Int) : Int {
        return if a > b { a } else { b };
    }

    function Abs(x : Int) : Int {
        return if x < 0 { -x } else { x };
    }
}

namespace Example {
    import Stats.Min;
    import Stats.Max;

    @EntryPoint()
    function Main() : (Int, Int) {
        // Abs(-3); // compile error: Abs was not imported
        return (Min(3, 7), Max(3, 7));
    }
}
