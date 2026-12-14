var isReady : boolean = true
var hasError : boolean = false

var canProceed = isReady && !hasError
var blocked = !isReady || hasError

print("canProceed=${canProceed}, blocked=${blocked}")
print("type=${typeof isReady}")
// if (1) { } // compile error: int cannot be used where boolean is required
