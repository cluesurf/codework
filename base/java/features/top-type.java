public class TopType {
    static String describeAny(Object value) {
        return switch (value) {
            case Integer number -> String.valueOf(number);
            case String text -> text;
            case Boolean flag -> String.valueOf(flag);
            default -> String.valueOf(value);
        };
    }

    public static void main(String[] args) {
        System.out.println(describeAny(42));
        System.out.println(describeAny("ok"));
        System.out.println(describeAny(true));
    }
}
