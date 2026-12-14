class FixedWidthIntegers {
    public static void main(String[] args) {
        byte small = 127;
        char port = 65535;
        long counter = 1_000_000_000_000L;
        //@ assert Byte.BYTES == 1 && Character.BYTES == 2 && Long.BYTES == 8;
        System.out.println("Int8 bytes=" + Byte.BYTES + " val=" + small);
        System.out.println("UInt16 bytes=" + Character.BYTES + " val=" + (int) port);
        System.out.println("Int64 bytes=" + Long.BYTES + " val=" + counter);
    }
}
