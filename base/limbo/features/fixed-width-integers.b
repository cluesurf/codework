reportWidths(): (int, int, int) {
    small: byte = byte 127;            # 8-bit unsigned (1 byte)
    port: int = 65535;                 # 32-bit signed (4 bytes)
    counter: big = big 1000000000000;  # 64-bit signed (8 bytes)
    if (int small == 127 && port == 65535 && counter > big 0) {
        return (1, 4, 8);
    }
    return (0, 0, 0);
}
