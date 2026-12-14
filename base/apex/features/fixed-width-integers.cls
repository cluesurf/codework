public class FixedWidthDemo {
    public static Map<String, Integer> byteSizes() {
        Integer small = 127;                // 32-bit signed Integer (4 bytes)
        Integer port = 65535;               // 32-bit signed Integer (4 bytes)
        Long counter = 1000000000000L;      // 64-bit signed Long (8 bytes)
        return new Map<String, Integer>{
            'Integer' => 4,
            'Long' => 8,
            'check' => small + port + (counter > 0 ? 1 : 0)
        };
    }
}
