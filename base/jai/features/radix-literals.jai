#import "Basic";

main :: () {
    // Jai provides 0b (binary) and 0x (hexadecimal) literals; octal is parsed with base = 8.
    binary := 0b101010;
    hex    := 0x2A;
    octal  := string_to_int("52", base = 8);

    assert(binary == 42 && octal == 42 && hex == 42);
    print("bin=% oct=% hex=% equal=%\n", binary, octal, hex, binary == hex && hex == octal);
}
