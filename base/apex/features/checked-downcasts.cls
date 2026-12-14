public class DowncastUtil {
    public static Integer stringLengthOrMinusOne(Object value) {
        if (value instanceof String) {
            String text = (String) value;
            return text.length();
        }
        return -1;
    }
}
