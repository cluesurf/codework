public class CheckedArithmetic {
    static int checkedAddU8(int left, int right) {
        int sum = Math.addExact(left, right);
        if (sum < 0 || sum > 255) {
            throw new ArithmeticException("uint8 overflow: " + sum);
        }
        return sum;
    }

    public static void main(String[] args) {
        System.out.println(checkedAddU8(200, 50));
        try {
            System.out.println(checkedAddU8(250, 10));
        } catch (ArithmeticException error) {
            System.out.println(error.getMessage());
        }
    }
}
