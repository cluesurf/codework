namespace Example {
    @EntryPoint()
    function Main() : (Int, Bool) {
        let binaryVal = 0b101010;
        let octalVal = 0o52;
        let hexVal = 0x2A;
        let allEqual = binaryVal == octalVal and octalVal == hexVal;
        return (hexVal, allEqual);
    }
}
