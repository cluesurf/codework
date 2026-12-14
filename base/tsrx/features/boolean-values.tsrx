export const isReady: boolean = true
export const hasError: boolean = false

export const canProceed: boolean = isReady && !hasError
export const shouldAbort: boolean = !isReady || hasError
export const isBool: boolean = typeof isReady === 'boolean'

// Passing an integer `1` where `boolean` is required is rejected statically.
console.log(canProceed, shouldAbort, isBool)
