export function findCity(code: string): string | undefined {
  if (code === 'BKY') {
    return 'Berkeley'
  }
  return undefined
}

export function cityOrUnknown(code: string): string {
  return findCity(code) ?? 'unknown'
}

console.log(cityOrUnknown('BKY'))
console.log(cityOrUnknown('ZZZ'))
