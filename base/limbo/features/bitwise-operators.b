bitwiseOps(): (int, int, int, int) {
    maskA := 2r1100;
    maskB := 2r1010;
    band := maskA & maskB;        # 8
    bor  := maskA | maskB;        # 14
    bxor := maskA ^ maskB;        # 6
    bnot := (~maskA) & 2r1111;    # 3
    return (band, bor, bxor, bnot);
}
