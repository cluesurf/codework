class Main {
    static function summarize():Int {
        final count = 42;
        final scores = [1.5, 2.5];
        return count + scores.length;
    }

    static function main() {
        trace(summarize());
    }
}
