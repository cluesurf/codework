class ConstantDeclarations {
    static final int MAX_RETRIES = 3;

    /*@ public normal_behavior
      @   requires extra >= 0 && extra <= Integer.MAX_VALUE - MAX_RETRIES;
      @   ensures \result == MAX_RETRIES + extra;
      @   pure
      @*/
    static int totalAttempts(int extra) {
        return MAX_RETRIES + extra;
    }

    public static void main(String[] args) {
        System.out.println(totalAttempts(2));
    }
}
