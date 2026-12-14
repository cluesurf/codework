checkRadix(): int {
    binVal := 2r101010;
    octVal := 8r52;
    hexVal := 16r2A;
    return binVal == 42 && octVal == 42 && hexVal == 42;
}
