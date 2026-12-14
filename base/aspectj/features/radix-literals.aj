public class RadixLiterals {
    public static boolean allEqualFortyTwo() {
        int binary = 0b101010;
        int octal = 052;
        int hex = 0x2A;
        return binary == 42 && octal == 42 && hex == 42;
    }
}
