public class BooleanDemo {
    public static List<Boolean> evaluate() {
        Boolean isReady = true;
        Boolean hasError = false;
        // Apex rejects using Integer 1 where a Boolean condition is required
        return new List<Boolean>{ isReady && !hasError, !isReady || hasError };
    }
}
