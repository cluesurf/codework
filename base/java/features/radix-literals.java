public class RadixLiterals {
    public static void main(String[] args) {
        int binary = 0b101010;
        int octal = 052;
        int hexadecimal = 0x2A;
        boolean allEqual = binary == octal && octal == hexadecimal;
        System.out.println(binary + " " + octal + " " + hexadecimal + " " + allEqual);
    }
}
