public class TimeoutConfig {
    public static Integer resolveTimeout(Integer timeout) {
        return timeout ?? 30;
    }

    public static List<Integer> sample() {
        return new List<Integer>{ resolveTimeout(0), resolveTimeout(null) };
    }
}
