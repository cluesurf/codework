fn evaluateFlags() -> vec2<bool> {
    let isReady: bool = true;
    let hasError: bool = false;
    let ok: bool = isReady && !hasError;
    let blocked: bool = !isReady || hasError;
    return vec2<bool>(ok, blocked);
}
