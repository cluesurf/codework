boolean isReady = true
boolean hasError = false

assert (isReady && !hasError)
assert !(!isReady || hasError)
assert !(false || (3 > 5))
assert isReady instanceof Boolean
println([isReady && !hasError, !isReady || hasError, isReady.class.simpleName])
