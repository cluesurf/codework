namespace Example {
    function RecordPing() : Unit {
        Message("ping");
    }

    function VerifyUnit() : Bool {
        let done : Unit = RecordPing();
        return done == ();
    }

    @EntryPoint()
    function Main() : Bool {
        return VerifyUnit();
    }
}
