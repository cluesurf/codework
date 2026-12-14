public class IteratorLoops {
    public static def totalChars(words: Rail[String]): Long {
        var total: Long = 0;
        for (word in words) {
            total += word.length();
        }
        return total;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(totalChars(["ant", "bear", "cat"]));
        Console.OUT.println(totalChars(new Rail[String](0)));
    }
}
