public class SignRecorder {
    public static void recordSign(Integer n, List<String> log) {
        if (n > 0) {
            log.add('pos');
        } else if (n == 0) {
            log.add('zero');
        } else {
            log.add('neg');
        }
    }
}
