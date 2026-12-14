public class BooleanValues {
    public static boolean[] evaluate() {
        boolean isReady = true;
        boolean hasError = false;
        boolean canProceed = isReady && !hasError;
        boolean failed = !isReady || hasError;
        // Integers like 1 cannot be used where boolean is required.
        return new boolean[] { canProceed, failed }; // { true, false }
    }
}
