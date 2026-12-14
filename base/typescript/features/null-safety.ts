function findCity(code: string): string | undefined {
  return code === 'BKY' ? 'Berkeley' : undefined
}

function cityOrUnknown(code: string): string {
  return findCity(code) ?? 'unknown'
}

console.log(cityOrUnknown('BKY'))
console.log(cityOrUnknown('ZZZ'))
