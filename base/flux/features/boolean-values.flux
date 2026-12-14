import "array"

isReady = true
hasError = false
canProceed = isReady and not hasError
shouldAbort = not isReady or hasError
// Flux enforces strict booleans: integers like 1 fail type checking in boolean expressions.

array.from(rows: [{ canProceed: canProceed, shouldAbort: shouldAbort }])
    |> yield(name: "booleans")
