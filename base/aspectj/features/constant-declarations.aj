public class ConstantDeclarations {
    public static final int MAX_RETRIES = 3;

    public static int totalAttempts(int extra) {
        return MAX_RETRIES + extra;
    }

    public static void main(String[] args) {
        System.out.println(totalAttempts(2)); // 5
    }
}
