namespace Example {
    @EntryPoint()
    function Main() : (Int, Int, Int, Int) {
        let maskA = 0b1100;
        let maskB = 0b1010;
        let bitAnd = maskA &&& maskB;
        let bitOr = maskA ||| maskB;
        let bitXor = maskA ^^^ maskB;
        let bitNot4 = (~~~maskA) &&& 0b1111;
        return (bitAnd, bitOr, bitXor, bitNot4);
    }
}
