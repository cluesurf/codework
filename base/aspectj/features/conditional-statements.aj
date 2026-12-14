import java.util.List;

public class ConditionalStatements {
    public static void recordSign(int n, List<String> log) {
        if (n > 0) {
            log.add("pos");
        } else if (n == 0) {
            log.add("zero");
        } else {
            log.add("neg");
        }
    }
}
