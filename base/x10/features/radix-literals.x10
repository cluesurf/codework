public class RadixLiterals {
    public static def main(args: Rail[String]) {
        // X10 supports decimal, octal (leading 0), and hexadecimal (0x) literals,
        // and parses binary strings via Long.parse with radix 2.
        val binary = Long.parse("101010", 2n);
        val octal = 052;
        val hex = 0x2A;

        assert binary == 42 && octal == 42 && hex == 42;
        Console.OUT.println(binary + " " + octal + " " + hex);
    }
}
