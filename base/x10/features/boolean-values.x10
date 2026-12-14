public class BooleanValues {
    public static def main(args: Rail[String]) {
        val isReady: Boolean = true;
        val hasError: Boolean = false;

        val canProceed = isReady && !hasError;
        val failed = !isReady || hasError;
        val check = false || (3 > 5);

        assert true instanceof Boolean;
        // if (1) {} // compile error: integers are not valid Boolean conditions
        Console.OUT.println(canProceed + " " + failed + " " + check);
    }
}
