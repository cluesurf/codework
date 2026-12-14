class ReadFrames {
    static final class Box {
        /*@ spec_public @*/ int value;
        Box(int value) { this.value = value; }
    }

    /*@ public normal_behavior
      @   requires a != null && b != null;
      @   accessible a.value, b.value;
      @   assignable \nothing;
      @   ensures \result == a.value + b.value;
      @   pure
      @*/
    static int boxSum(Box a, Box b) {
        return a.value + b.value;
    }

    public static void main(String[] args) {
        Box a = new Box(4);
        Box b = new Box(6);
        Box c = new Box(1);
        int before = boxSum(a, b);
        c.value = 99;
        //@ assert boxSum(a, b) == before;
        System.out.println(before + " " + boxSum(a, b));
    }
}
