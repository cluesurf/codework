// Power Fx uses a distinct Boolean type with !, &&, and || operators
isReady = true;
hasError = false;

canProceed = isReady && !hasError;  // true
shouldAbort = !isReady || hasError; // false
comparisonOr = false || (3 > 5);    // false

// Integers are not implicitly booleans; explicit Boolean() conversion is required
explicitFlag = Boolean(1);          // true
