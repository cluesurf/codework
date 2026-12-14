struct ScopePair {
    innerTotal: Int;
    outerTotal: Int;
}

fun inspectScopes(): ScopePair {
    let total: Int = 10;
    let innerTotal: Int = 0;
    if (true) {
        let total: Int = 25;
        innerTotal = total;
    }
    return ScopePair{ innerTotal: innerTotal, outerTotal: total };
}
