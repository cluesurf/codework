public class CheckedDowncasts {
    public static def stringLengthOrMinusOne(value: Any): Long {
        try {
            val text = value as String;
            return text.length();
        } catch (err: ClassCastException) {
            return -1;
        }
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(stringLengthOrMinusOne("hello"));
        Console.OUT.println(stringLengthOrMinusOne(42));
    }
}
