var isReady = true
var hasError = false

var canProceed = isReady && !hasError
var blocked = !isReady || hasError
System.print("canProceed=%(canProceed) blocked=%(blocked) oneIsBool=%(1 is Bool)")
