class InfixApplication {
    // Built-in arithmetic, comparison, and JML implication operators apply in infix position.
    /*@ public normal_behavior
      @   requires divisor != 0;
      @   ensures \result <==> (dividend % divisor == 0);
      @   pure
      @*/
    static boolean divides(int divisor, int dividend) {
        return dividend % divisor == 0;
    }

    public static void main(String[] args) {
        boolean threeDividesTwelve = divides(3, 12);
        boolean fiveDividesTwelve = divides(5, 12);
        //@ assert threeDividesTwelve && !fiveDividesTwelve;
        System.out.println(threeDividesTwelve + " " + fiveDividesTwelve);
    }
}
