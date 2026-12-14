eval-flags() = {
  let isReady = true
  let hasError = false
  let ready-ok = isReady && !hasError
  let has-issue = !isReady || hasError
  -- Using 1 as a Bool is rejected statically
  (ready-ok, has-issue)
}
