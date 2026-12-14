isReady = %t;
hasError = %f;
canRun = isReady & ~hasError;   // %t
blocked = ~isReady | hasError;  // %f
isDistinct = (typeof(isReady) == "boolean") & (typeof(1) <> "boolean");
disp([canRun, blocked, isDistinct]); // T  F  T
