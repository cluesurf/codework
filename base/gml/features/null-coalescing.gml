function resolve_timeout(timeout) {
    return timeout ?? 30;
}

var explicit_zero = resolve_timeout(0);
var defaulted = resolve_timeout(undefined);
