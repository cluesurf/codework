class BraceDelimitedBlocks {
    /*@ public normal_behavior
      @   requires low <= high;
      @   ensures \result >= low && \result <= high;
      @   pure
      @*/
    static int clamp(int value, int low, int high) {
        if (value < low) {
            return low;
        }
        if (value > high) {
            return high;
        }
        return value;
    }

    public static void main(String[] args) {
        System.out.println(clamp(15, 0, 10) + " " + clamp(-3, 0, 10) + " " + clamp(7, 0, 10));
    }
}
