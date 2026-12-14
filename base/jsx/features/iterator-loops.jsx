export function totalChars(words) {
  let total = 0
  for (const word of words) {
    total += word.length
  }
  return total
}

export const count = totalChars(['ant', 'bear', 'cat'])
