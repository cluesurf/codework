class ShiftOperators {
    public static void main(String[] args) {
        int left = 3 << 2;
        int arithmeticRight = -16 >> 2;
        int logicalRight = -16 >>> 2;
        //@ assert left == 12 && arithmeticRight == -4 && logicalRight == 1073741820;
        System.out.println(left + " " + arithmeticRight + " " + logicalRight);
    }
}
