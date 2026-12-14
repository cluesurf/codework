public class Exceptions {
    static int parsePositive(String text) {
        int value = Integer.parseInt(text);
        if (value <= 0) {
            throw new IllegalArgumentException("Expected positive number");
        }
        return value;
    }

    public static int parseOrZero(String text) {
        try {
            return parsePositive(text);
        } catch (IllegalArgumentException error) {
            return 0;
        }
    }
}
