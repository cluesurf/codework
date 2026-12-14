namespace Example {
    // Q# Int is a fixed 64-bit signed two's-complement integer (8 bytes) on all targets.
    @EntryPoint()
    function Main() : (Int, Int, Int, Int) {
        let small : Int = 127;
        let port : Int = 65535;
        let counter : Int = 1_000_000_000_000;
        let maxInt64 : Int = 0x7FFF_FFFF_FFFF_FFFF;
        return (small, port, counter, maxInt64);
    }
}
