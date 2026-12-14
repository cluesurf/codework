export function requireBoolean(flag: boolean): boolean {
  return flag
}

const isReady = true
const hasError = false

const canProceed = isReady && !hasError
const failed = !isReady || hasError
const comparison = hasError || 3 > 5

// requireBoolean(1) -> compile error: Argument of type 'number' is not assignable to parameter of type 'boolean'.
console.log(canProceed, failed, comparison, typeof true === 'boolean', requireBoolean(canProceed))
