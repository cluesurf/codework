public class NumericSuffixes {
    public static void main(String[] args) {
        byte small = (byte) 255;
        long wide = 1000L;
        float ratio = 0.5F;
        System.out.println(Byte.BYTES + " " + Long.BYTES + " " + Float.BYTES
                + " -> " + (small & 0xFF) + " " + wide + " " + ratio);
    }
}
