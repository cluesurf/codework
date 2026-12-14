class SecretCounter {
    private var count:Int = 0;

    public function new() {}

    public function next():Int {
        count++;
        return count;
    }
}

class Main {
    static function main() {
        final counter = new SecretCounter();
        trace(counter.next());
        trace(counter.next());
        // trace(counter.count); // Compile-time error: Cannot access private field count
    }
}
