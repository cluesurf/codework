let isReady = true
let hasError = false

# Integers like 1 cannot be used directly as booleans in Nim.
echo isReady and not hasError
echo not isReady or hasError
echo typeof(true) is bool
