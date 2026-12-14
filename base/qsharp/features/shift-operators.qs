namespace Example {
    @EntryPoint()
    function Main() : (Int, Int, Int) {
        let leftShift = 3 <<< 2;
        let arithRight = -16 >>> 2;
        let logicalRight32 = (-16 &&& 0xFFFF_FFFF) >>> 2;
        return (leftShift, arithRight, logicalRight32);
    }
}
