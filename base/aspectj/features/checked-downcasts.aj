public class CheckedDowncasts {
    public static int stringLengthOrMinusOne(Object value) {
        if (value instanceof String) {
            String text = (String) value;
            return text.length();
        }
        return -1;
    }

    public static void main(String[] args) {
        System.out.println(stringLengthOrMinusOne("AspectJ")); // 7
        System.out.println(stringLengthOrMinusOne(42));        // -1
    }
}
