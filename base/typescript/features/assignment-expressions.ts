export function countLongWords(words: readonly string[]): number {
  const longLengths: number[] = []
  let length = 0
  for (const word of words) {
    if ((length = word.length) > 3) {
      longLengths.push(length)
    }
  }
  return longLengths.length
}

console.log(countLongWords(['cat', 'apple', 'dog', 'banana']))
console.log(countLongWords(['a', 'to', 'be']))
