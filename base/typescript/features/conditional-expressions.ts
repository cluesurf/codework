export function classify(temperature: number): string {
  const tier = temperature >= 30 ? 'hot' : temperature >= 15 ? 'mild' : 'cold'
  return tier
}

console.log(classify(32))
console.log(classify(20))
console.log(classify(5))
