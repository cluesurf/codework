namespace Example {
    function SafeDivides(divisor : Int, dividend : Int) : Bool {
        return divisor != 0 and (dividend % divisor == 0);
    }

    operation ProbeFlip(flag : Qubit) : Bool {
        X(flag);
        return true;
    }

    @EntryPoint()
    operation Main() : (Bool, Bool, Result) {
        let divisible = SafeDivides(0, 10);
        use flag = Qubit();
        let skipped = true or ProbeFlip(flag);
        let observed = M(flag);
        Reset(flag);
        return (divisible, skipped, observed);
    }
}
