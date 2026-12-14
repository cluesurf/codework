namespace Example {
    import Std.Measurement.MResetZ;

    operation ApplyControlledFlip(flipControl : Bool) : Result {
        use controlQubit = Qubit();
        use targetQubit = Qubit();
        if flipControl {
            X(controlQubit);
        }
        Controlled X([controlQubit], targetQubit);
        let outcome = MResetZ(targetQubit);
        Reset(controlQubit);
        return outcome;
    }

    @EntryPoint()
    operation Main() : (Result, Result) {
        return (ApplyControlledFlip(false), ApplyControlledFlip(true));
    }
}
