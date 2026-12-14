class LoopInvariants {
    /*@ public normal_behavior
      @   requires n >= 0 && n <= 10000;
      @   ensures \result == n * (n - 1) / 2;
      @   pure
      @*/
    static int sumUpTo(int n) {
        int i = 0;
        int total = 0;
        //@ loop_invariant 0 <= i && i <= n;
        //@ loop_invariant total == i * (i - 1) / 2;
        //@ decreases n - i;
        while (i < n) {
            total += i;
            i++;
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(sumUpTo(5));
    }
}
