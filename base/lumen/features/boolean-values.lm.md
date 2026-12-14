cell main() -> (Bool, Bool)
  let isReady: Bool = true
  let hasError: Bool = false
  let ok = isReady and not hasError
  let bad = not isReady or hasError
  return (ok, bad)
end
