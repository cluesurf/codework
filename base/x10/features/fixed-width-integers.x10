public class FixedWidthIntegers {
    public static def main(args: Rail[String]) {
        val small: Byte = 127y;
        val port: UShort = 65535us;
        val counter: Long = 1000000000000L;

        assert small == Byte.MAX_VALUE;
        assert port == UShort.MAX_VALUE;

        Console.OUT.println("Byte (1 byte): " + small);
        Console.OUT.println("UShort (2 bytes): " + port);
        Console.OUT.println("Long (8 bytes): " + counter);
    }
}
