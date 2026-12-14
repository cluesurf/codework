class ThreeClauseLoops {
    //@ requires limit >= 1;
    //@ ensures \result >= 0;
    //@ pure
    static int sumPowersBelow(int limit) {
        int total = 0;
        //@ loop_invariant total >= 0 && power >= 1;
        //@ decreases limit - power;
        for (int power = 1; power < limit; power *= 2) {
            total += power;
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(sumPowersBelow(100) + " " + sumPowersBelow(10));
    }
}
