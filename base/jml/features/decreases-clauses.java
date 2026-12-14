class DecreasesClauses {
    /*@ public normal_behavior
      @   requires m >= 0 && n >= 0;
      @   ensures \result > n;
      @   measured_by m, n;
      @   pure
      @*/
    static int ack(int m, int n) {
        if (m == 0) {
            return n + 1;
        }
        if (n == 0) {
            return ack(m - 1, 1);
        }
        return ack(m - 1, ack(m, n - 1));
    }

    public static void main(String[] args) {
        //@ assert ack(2, 3) == 9;
        System.out.println(ack(2, 3));
    }
}
