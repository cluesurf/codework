import java.util.ArrayList;
import java.util.List;

class ConditionalStatements {
    //@ requires log != null;
    //@ ensures log.size() == \old(log.size()) + 1;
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
        List<String> log = new ArrayList<>();
        recordSign(4, log);
        recordSign(0, log);
        recordSign(-9, log);
        System.out.println(log);
    }
}
