class Continue {
    //@ requires items != null;
    //@ ensures \result >= 0;
    //@ pure
    static int sumPositive(int[] items) {
        int total = 0;
        //@ loop_invariant 0 <= index && index <= items.length && total >= 0;
        //@ decreases items.length - index;
        for (int index = 0; index < items.length; index++) {
            if (items[index] <= 0) {
                continue;
            }
            total += items[index];
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(sumPositive(new int[] { 3, -1, 4, -2, 5 }));
        System.out.println(sumPositive(new int[] { -5, -1 }));
    }
}
