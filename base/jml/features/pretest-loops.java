class PretestLoops {
    /*@ public normal_behavior
      @   requires n >= 1;
      @   ensures \result >= 0;
      @   pure
      @*/
    static int halvings(int n) {
        int current = n;
        int steps = 0;
        //@ loop_invariant current >= 1 && steps >= 0;
        //@ decreases current;
        while (current > 1) {
            current /= 2;
            steps++;
        }
        return steps;
    }

    public static void main(String[] args) {
        System.out.println(halvings(16) + " " + halvings(1));
    }
}
