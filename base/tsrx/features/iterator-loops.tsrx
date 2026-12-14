export function total_chars(words: Iterable<string>): number {
  let total = 0
  for (const word of words) {
    total += word.length
  }
  return total
}

console.log(total_chars(['ant', 'bear', 'cat']))
console.log(total_chars([]))
