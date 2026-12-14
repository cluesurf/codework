public class Exceptions {
    static int parsePositive(String text) {
        int value = Integer.parseInt(text);
        if (value <= 0) {
            throw new IllegalArgumentException("must be positive");
        }
        return value;
    }

    static int safePositive(String text) {
        try {
            return parsePositive(text);
        } catch (IllegalArgumentException error) {
            return 0;
        }
    }

    public static void main(String[] args) {
        System.out.println(safePositive("12") + " " + safePositive("-4"));
    }
}
