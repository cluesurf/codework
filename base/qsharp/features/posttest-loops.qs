namespace Example {
    operation CountDigits(n : Int) : Int {
        mutable remaining = n;
        mutable digits = 0;
        repeat {
            set remaining = remaining / 10;
            set digits += 1;
        } until remaining == 0;
        return digits;
    }

    @EntryPoint()
    operation Main() : (Int, Int) {
        return (CountDigits(0), CountDigits(4096));
    }
}
