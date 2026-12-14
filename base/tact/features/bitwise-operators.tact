struct BitResults {
    andVal: Int;
    orVal: Int;
    xorVal: Int;
    notVal: Int;
}

fun computeBits(): BitResults {
    let maskA: Int = 0b1100;
    let maskB: Int = 0b1010;
    return BitResults{
        andVal: maskA & maskB,
        orVal: maskA | maskB,
        xorVal: maskA ^ maskB,
        notVal: (~maskA) & 0b1111,
    };
}
