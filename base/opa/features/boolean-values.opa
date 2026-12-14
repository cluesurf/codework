bool isReady = true;
bool hasError = false;

bool canProceed = isReady && !hasError;
bool blocked = !isReady || hasError;
bool comparison = false || (3 > 5);

// Opa distinguishes bool strictly from int; integers cannot stand in for conditions.
println("{canProceed}, {blocked}, {comparison}");
