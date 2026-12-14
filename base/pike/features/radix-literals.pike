int main() {
    int binary_value = 0b101010;
    int octal_value = 052;
    int hex_value = 0x2A;
    int(0..1) all_equal = (binary_value == 42) && (octal_value == 42) && (hex_value == 42);
    write("%d %d %d equal=%d\n", binary_value, octal_value, hex_value, all_equal);
    return 0;
}
