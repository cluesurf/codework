const isReady = true
const hasError = false
const canProceed = isReady && !hasError
const blocked = !isReady || hasError
const strictBool = typeof 1 === "boolean"
console.log(canProceed, blocked, strictBool)
