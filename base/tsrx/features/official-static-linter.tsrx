// Checked with ESLint and TypeScript lint rules on `.tsrx` files:
// flags unused variable `temp = 5` and redundant check `flag === true`.
export function checkFlag(flag: boolean): string {
  const temp = 5
  if (flag === true) {
    return 'enabled'
  }
  return 'disabled'
}

// Idiomatic lint-clean equivalent:
export function checkFlagClean(flag: boolean): string {
  return flag ? 'enabled' : 'disabled'
}
