function totalLength(words) {
  let total = 0
  for (const word of words) {
    total += word.length
  }
  return total
}

console.log(totalLength(['ant', 'bear', 'cat']))
console.log(totalLength([]))
