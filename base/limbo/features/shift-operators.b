shiftOps(): (int, int, int) {
    left := 3 << 2;          # 12
    arith := -16 >> 2;       # -4
    logical := -16 >>> 2;    # 1073741820
    return (left, arith, logical);
}
