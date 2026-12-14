class Main {
    static function main() {
        final port = 8080;
        final nextPort = port + 1;
        // port = 9090; // Compile-time error: Cannot assign to final
        trace(nextPort);
    }
}
