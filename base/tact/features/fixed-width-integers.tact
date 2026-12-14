struct FixedWidths {
    small: Int as int8;
    port: Int as uint16;
    counter: Int as int64;
}

fun buildFixedWidths(): FixedWidths {
    return FixedWidths{
        small: 127,
        port: 65535,
        counter: 1000000000000,
    };
}
