class OldValues {
    static final class Counter {
        /*@ spec_public @*/ int value;
        Counter(int value) { this.value = value; }
    }

    /*@ public normal_behavior
      @   requires counter != null;
      @   assignable counter.value;
      @   ensures counter.value == \old(counter.value) + delta;
      @*/
    static void bump(Counter counter, int delta) {
        counter.value += delta;
    }

    public static void main(String[] args) {
        Counter counter = new Counter(10);
        bump(counter, 3);
        //@ assert counter.value == 13;
        System.out.println(counter.value);
    }
}
