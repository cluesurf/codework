const isReady = true
const hasError = false

console.log(isReady && !hasError)
console.log(!isReady || hasError)
console.log(hasError || 3 > 5)
console.log(typeof isReady === 'boolean')
console.log(Boolean(1), Boolean(0))
