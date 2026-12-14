#include <core.p4>

control BooleanValuesDemo(out bool readyAndClean, out bool failOrNotReady) {
    apply {
        bool isReady  = true;
        bool hasError = false;

        readyAndClean  = isReady && !hasError;  // true
        failOrNotReady = !isReady || hasError;  // false

        // Integers cannot be used directly as bool; explicit comparison is required
        bool fromInt = (32w1 != 32w0);
        readyAndClean = readyAndClean && fromInt;
    }
}
