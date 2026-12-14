OPENQASM 3.0;

bool isReady = true;
bool hasError = false;

bool canProceed = isReady && !hasError;
bool blocked = !isReady || hasError;
// Distinct bool type rejects implicit raw integers without explicit bool(1).
