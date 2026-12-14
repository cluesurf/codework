public class TypePatterns {
    static int describeAny(Object value) {
        return switch (value) {
            case Integer n -> n * 2;
            case String s -> s.length();
            default -> 0;
        };
    }

    public static void main(String[] args) {
        System.out.println(describeAny(21) + " " + describeAny("hello") + " " + describeAny(true));
    }
}
