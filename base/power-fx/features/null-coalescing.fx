// Coalesce() returns the first non-blank value, preserving explicit 0
resolveTimeout(timeoutSeconds: Number): Number =
    Coalesce(timeoutSeconds, 30);

defaultTimeout = resolveTimeout(Blank()); // 30
zeroTimeout = resolveTimeout(0);          // 0
customTimeout = resolveTimeout(10);       // 10
