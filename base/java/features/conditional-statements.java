import java.util.ArrayList;
import java.util.List;

public class ConditionalStatements {
    static void recordSign(int n, List<String> log) {
        if (n > 0) {
            log.add("pos");
        } else if (n == 0) {
            log.add("zero");
        } else {
            log.add("neg");
        }
    }

    public static void main(String[] args) {
        for (int n : new int[] {4, 0, -9}) {
            List<String> log = new ArrayList<>();
            recordSign(n, log);
            System.out.println(log);
        }
    }
}
