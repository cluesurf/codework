namespace Example {
    @EntryPoint()
    function Main() : (Bool, Bool) {
        let isReady : Bool = true;
        let hasError : Bool = false;
        // if 1 { } // compile error: expected Bool, found Int
        let canProceed = isReady and not hasError;
        let blocked = (not isReady) or hasError or (3 > 5);
        return (canProceed, blocked);
    }
}
