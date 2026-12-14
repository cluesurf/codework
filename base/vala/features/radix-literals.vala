void main () {
    int binary = 0b101010;
    int octal = 0o52;
    int hexadecimal = 0x2A;

    assert (binary == 42 && octal == 42 && hexadecimal == 42);
    print ("%d %d %d\n", binary, octal, hexadecimal);
}
