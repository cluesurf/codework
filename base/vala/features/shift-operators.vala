void main () {
    int32 left_shifted = 3 << 2;
    int32 arithmetic_right = (-16) >> 2;
    uint32 logical_right = ((uint32) (-16)) >> 2;

    assert (left_shifted == 12);
    assert (arithmetic_right == -4);
    assert (logical_right == 1073741820U);
    print ("%d %d %u\n", left_shifted, arithmetic_right, logical_right);
}
