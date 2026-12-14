#include <core.p4>

const string greeting = "Hello, \"world\"\n";

extern void log_message(in string text);

control StringLiteralsDemo() {
    apply {
        // Passes escaped compile-time string literal to the target logger
        log_message(greeting);
    }
}
