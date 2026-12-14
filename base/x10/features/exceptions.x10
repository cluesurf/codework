public class Exceptions {
    public static def parsePositive(text: String): Long {
        val value = Long.parse(text);
        if (value <= 0) {
            throw new IllegalArgumentException("expected positive integer: " + text);
        }
        return value;
    }

    public static def safePositive(text: String): Long {
        try {
            return parsePositive(text);
        } catch (err: Exception) {
            return 0;
        }
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(safePositive("12"));
        Console.OUT.println(safePositive("-4"));
    }
}
