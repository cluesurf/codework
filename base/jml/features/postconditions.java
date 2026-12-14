class Postconditions {
    /*@ public normal_behavior
      @   requires x > Integer.MIN_VALUE;
      @   ensures \result >= 0 && (\result == x || \result == -x);
      @   pure
      @*/
    static int absValue(int x) {
        return x < 0 ? -x : x;
    }

    public static void main(String[] args) {
        System.out.println(absValue(-7) + " " + absValue(4));
    }
}
