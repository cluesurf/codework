function main() -> void {
  let isReady: bool = true;
  let hasError: bool = false;
  let ok: bool = isReady && !hasError;
  let failed: bool = !isReady || hasError;
  let check: bool = false || (3 > 5);
  // Integers such as `1` are rejected statically where `bool` is required.
  log.info(ok);
  log.info(failed);
  log.info(check);
}
