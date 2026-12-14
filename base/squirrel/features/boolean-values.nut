local isReady = true;
local hasError = false;
local canRun = isReady && !hasError;
local blocked = !isReady || hasError;
local isStrictBool = typeof(canRun) == "bool" && typeof(1) == "integer";
print(canRun + ", " + blocked + ", strict=" + isStrictBool + "\n");
