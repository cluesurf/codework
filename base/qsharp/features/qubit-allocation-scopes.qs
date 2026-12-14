namespace Example {
    import Std.Measurement.MResetZ;

    @EntryPoint()
    operation Main() : Result {
        use q = Qubit();
        H(q);
        let result = MResetZ(q);
        return result;
    }
}
