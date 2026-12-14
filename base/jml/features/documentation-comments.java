class DocumentationComments {
    /**
     * Returns twice the supplied integer.
     *
     * @param n input integer value
     * @return doubled value
     */
    /*@ public normal_behavior
      @   requires Integer.MIN_VALUE / 2 <= n && n <= Integer.MAX_VALUE / 2;
      @   ensures \result == 2 * n;
      @   pure
      @*/
    public static int doubleValue(int n) {
        return 2 * n;
    }

    public static void main(String[] args) {
        System.out.println(doubleValue(6));
    }
}
