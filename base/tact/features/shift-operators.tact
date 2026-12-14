struct ShiftResults {
    left: Int;
    arithRight: Int;
    logicRight: Int;
}

fun computeShifts(): ShiftResults {
    return ShiftResults{
        left: 3 << 2,
        arithRight: -16 >> 2,
        logicRight: ((-16) & 0xFFFFFFFF) >> 2,
    };
}
