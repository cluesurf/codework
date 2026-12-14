import java.util.List;

public class IteratorLoops {
    static int totalChars(Iterable<String> words) {
        int total = 0;
        for (String word : words) {
            total += word.length();
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(totalChars(List.of("ant", "bear", "cat")));
        System.out.println(totalChars(List.of()));
    }
}
