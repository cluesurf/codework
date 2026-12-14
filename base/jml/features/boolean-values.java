class BooleanValues {
    public static void main(String[] args) {
        boolean isReady = true;
        boolean hasError = false;
        boolean canRun = isReady && !hasError;
        boolean failed = !isReady || hasError;
        // if (1) {} // compile error: int cannot be converted to boolean
        //@ assert canRun && !failed && !(3 > 5);
        System.out.println(canRun + " " + failed);
    }
}
