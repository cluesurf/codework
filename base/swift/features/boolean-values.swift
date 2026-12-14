let isReady = true
let hasError = false

print(isReady && !hasError)
print(!isReady || hasError)
print(false || (3 > 5))
print(type(of: isReady) == Bool.self)
// if 1 {} fails compilation: Int is not convertible to Bool
