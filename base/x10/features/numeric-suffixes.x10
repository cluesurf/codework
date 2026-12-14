public class NumericSuffixes {
    public static def main(args: Rail[String]) {
        val small = 255uy;
        val wide = 1000L;
        val ratio = 0.5f;

        assert small instanceof UByte;
        assert wide instanceof Long;
        assert ratio instanceof Float;

        Console.OUT.println("small=" + small + " (1 byte)");
        Console.OUT.println("wide=" + wide + " (8 bytes)");
        Console.OUT.println("ratio=" + ratio + " (4 bytes)");
    }
}
