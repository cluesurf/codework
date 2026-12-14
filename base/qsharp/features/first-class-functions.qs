namespace Example {
    function AddOne(x : Int) : Int {
        return x + 1;
    }

    function Square(x : Int) : Int {
        return x * x;
    }

    function ApplyAll(transforms : (Int -> Int)[], start : Int) : Int {
        mutable current = start;
        for transform in transforms {
            set current = transform(current);
        }
        return current;
    }

    @EntryPoint()
    function Main() : Int {
        return ApplyAll([AddOne, Square], 3);
    }
}
