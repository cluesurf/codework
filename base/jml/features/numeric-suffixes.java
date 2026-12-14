class NumericSuffixes {
    public static void main(String[] args) {
        byte small = (byte) 255;
        long wide = 1000L;
        float ratio = 0.5F;
        //@ assert Byte.BYTES == 1 && Long.BYTES == 8 && Float.BYTES == 4;
        System.out.println(Byte.BYTES + " " + Long.BYTES + " " + Float.BYTES);
        System.out.println((small & 0xFF) + " " + wide + " " + ratio);
    }
}
