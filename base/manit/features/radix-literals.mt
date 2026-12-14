fn same_radix_values() -> bool {
    let binary = 0b101010;
    let octal = 0o52;
    let hexadecimal = 0x2A;
    let balanced_ternary: tryte = 0t+--+0;
    return binary == octal && octal == hexadecimal && binary == 42;
}
