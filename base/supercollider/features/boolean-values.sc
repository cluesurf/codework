(
var isReady = true;
var hasError = false;
var ok = isReady && hasError.not;
var bad = isReady.not || hasError;
// Using 1 in if (1) { ... } raises MustBeBooleanError.
[ok, bad].postln;
)
