public class Describer {
    public static String describe(Integer value) {
        return 'int: ' + value;
    }

    public static String describe(String value) {
        return 'text: ' + value;
    }

    public static String describe(Integer first, Integer second) {
        return 'pair: ' + (first + second);
    }
}
