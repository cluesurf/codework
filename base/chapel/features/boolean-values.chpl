const isReady = true;
const hasError = false;

const canRun = isReady && !hasError;
const failed = !isReady || hasError || (3 > 5);

// Integers do not implicitly coerce to bool in Chapel:
// if 1 then writeln("invalid"); // compile-time type error

assert(canRun && !failed && isReady.type == bool);
writeln("canRun=", canRun, " failed=", failed);
