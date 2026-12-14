// Capture a JDK Flight Recorder profile:
// java -XX:StartFlightRecording=filename=profile.jfr,settings=profile IntegratedProfilerAndTracer.java
public class IntegratedProfilerAndTracer {
    static long fib(int n) {
        return n <= 1 ? n : fib(n - 1) + fib(n - 2);
    }

    public static void main(String[] args) {
        System.out.println(fib(30));
    }
}
