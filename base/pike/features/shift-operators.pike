int main() {
    int left_shifted = 3 << 2;
    int arithmetic_right = -16 >> 2;
    // Pike ints are arbitrary-precision signed; mask to 32 bits for logical right shift.
    int logical_right_32 = ((-16) & 0xffffffff) >> 2;
    write("left=%d arithmetic=%d logical32=%d\n",
          left_shifted, arithmetic_right, logical_right_32);
    return 0;
}
