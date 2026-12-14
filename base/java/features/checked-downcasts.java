public class CheckedDowncasts {
    static int stringLengthOrMinusOne(Object value) {
        if (value instanceof String text) {
            return text.length();
        }
        return -1;
    }

    public static void main(String[] args) {
        System.out.println(stringLengthOrMinusOne("hello") + " " + stringLengthOrMinusOne(42));
    }
}
