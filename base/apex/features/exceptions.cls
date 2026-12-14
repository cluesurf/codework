public class PositiveParser {
    public class NonPositiveException extends Exception {}

    public static Integer parsePositive(String text) {
        Integer value = Integer.valueOf(text);
        if (value <= 0) {
            throw new NonPositiveException('Expected positive integer');
        }
        return value;
    }

    public static Integer parseOrZero(String text) {
        try {
            return parsePositive(text);
        } catch (NonPositiveException ex) {
            return 0;
        }
    }
}
