export function classify(temp: number): string {
  const tier = temp >= 30 ? 'hot' : temp >= 15 ? 'mild' : 'cold'
  return tier
}

console.log(classify(32))
console.log(classify(20))
console.log(classify(5))
