class ArrayBoundsChecking {
    /*@ public behavior
      @   requires numbers != null;
      @   ensures 0 <= index && index < numbers.length ==> \result == numbers[index];
      @   signals (ArrayIndexOutOfBoundsException) index < 0 || index >= numbers.length;
      @*/
    static int readAt(int[] numbers, int index) {
        return numbers[index];
    }

    public static void main(String[] args) {
        int[] numbers = { 10, 20, 30 };
        System.out.println(readAt(numbers, 2));
        try {
            readAt(numbers, 5);
        } catch (ArrayIndexOutOfBoundsException error) {
            System.out.println("bounds error: " + error.getMessage());
        }
    }
}
