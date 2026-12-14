function findCity(code) {
  return code === 'BKY' ? 'Berkeley' : null
}

function cityOrUnknown(code) {
  return findCity(code) ?? 'unknown'
}

console.log(cityOrUnknown('BKY'))
console.log(cityOrUnknown('ZZZ'))
