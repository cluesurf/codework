import java.util.List;

public class IteratorLoops {
    public static int totalLength() {
        List<String> words = List.of("ant", "bear", "cat");
        int total = 0;
        for (String word : words) {
            total += word.length();
        }
        return total; // 10
    }
}
