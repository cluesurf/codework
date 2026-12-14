class BitwiseOperators {
    public static void main(String[] args) {
        int maskA = 0b1100;
        int maskB = 0b1010;
        int both = maskA & maskB;
        int either = maskA | maskB;
        int exclusive = maskA ^ maskB;
        int inverted = (~maskA) & 0b1111;
        //@ assert both == 8 && either == 14 && exclusive == 6 && inverted == 3;
        System.out.println(both + " " + either + " " + exclusive + " " + inverted);
    }
}
