public class FixedWidthIntegers {
    public static void main(String[] args) {
        byte small = 127;
        char port = 65535;
        long counter = 1_000_000_000_000L;
        System.out.println("byte=" + Byte.BYTES + "B max=" + small);
        System.out.println("char(u16)=" + Character.BYTES + "B max=" + (int) port);
        System.out.println("long=" + Long.BYTES + "B value=" + counter);
    }
}
