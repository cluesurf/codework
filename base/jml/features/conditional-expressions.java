class ConditionalExpressions {
    /*@ public normal_behavior
      @   ensures temperature >= 30 ==> \result.equals("hot");
      @   ensures 15 <= temperature && temperature < 30 ==> \result.equals("mild");
      @   ensures temperature < 15 ==> \result.equals("cold");
      @   pure
      @*/
    static String classify(int temperature) {
        final String tier = temperature >= 30 ? "hot" : (temperature >= 15 ? "mild" : "cold");
        return tier;
    }

    public static void main(String[] args) {
        System.out.println(classify(32) + " " + classify(20) + " " + classify(5));
    }
}
