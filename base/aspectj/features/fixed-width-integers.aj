public class FixedWidthIntegers {
    public static void main(String[] args) {
        byte small = 127;
        char port = 65535;
        long counter = 1_000_000_000_000L;
        System.out.println(small + " -> " + Byte.BYTES + " bytes");
        System.out.println((int) port + " -> " + Character.BYTES + " bytes");
        System.out.println(counter + " -> " + Long.BYTES + " bytes");
    }
}
