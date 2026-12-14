export const isReady = true
export const hasError = false

export const logicChecks = {
  proceed: isReady && !hasError,
  blocked: !isReady || hasError,
  comparison: false || 3 > 5,
  isBooleanType: typeof true === 'boolean',
}
