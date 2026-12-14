function findDup(text: string): string | null {
  const match = text.match(/\b([a-z]+)\s+\1\b/)
  return match ? match[1] : null
}

console.log(findDup('the the cat'))
console.log(findDup('the cat sat'))
