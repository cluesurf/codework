class Main {
    static function main() {
        final isReady = true;
        final hasError = false;
        trace(isReady && !hasError);
        trace(!isReady || hasError);
        trace(false || (3 > 5));
        trace(Std.isOfType(true, Bool));
        // if (1) {} // Compile-time error: Int should be Bool
    }
}
