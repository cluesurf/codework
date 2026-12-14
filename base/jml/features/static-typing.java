class StaticTyping {
    /*@ public normal_behavior
      @   requires unitPrice >= 0 && quantity >= 0;
      @   ensures \result == unitPrice * quantity;
      @   pure
      @*/
    static int lineTotal(int unitPrice, int quantity) {
        return unitPrice * quantity;
    }

    public static void main(String[] args) {
        int total = lineTotal(15, 3);
        // lineTotal("15", 3); // compile-time type error
        System.out.println(total);
    }
}
