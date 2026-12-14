class PosttestLoops {
    /*@ public normal_behavior
      @   requires n >= 0;
      @   ensures \result >= 1;
      @   pure
      @*/
    static int countDigits(int n) {
        int remaining = n;
        int digits = 0;
        //@ loop_invariant remaining >= 0 && digits >= 0;
        //@ decreases remaining;
        do {
            remaining /= 10;
            digits++;
        } while (remaining > 0);
        return digits;
    }

    public static void main(String[] args) {
        System.out.println(countDigits(0) + " " + countDigits(4096));
    }
}
