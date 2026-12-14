class EarlyReturn {
    /*@ public normal_behavior
      @   requires numbers != null;
      @   ensures \result == -1 || \result % 2 == 0;
      @   pure
      @*/
    static int firstEven(int[] numbers) {
        //@ loop_invariant 0 <= index && index <= numbers.length;
        //@ decreases numbers.length - index;
        for (int index = 0; index < numbers.length; index++) {
            if (numbers[index] % 2 == 0) {
                return numbers[index];
            }
        }
        return -1;
    }

    public static void main(String[] args) {
        System.out.println(firstEven(new int[] { 1, 3, 8, 10 }));
        System.out.println(firstEven(new int[] { 1, 3, 5 }));
    }
}
