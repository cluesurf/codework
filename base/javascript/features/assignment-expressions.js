function countLongWords(words) {
  let count = 0
  let length = 0
  for (const word of words) {
    if ((length = word.length) > 3) {
      count += 1
    }
  }
  return count
}

console.log(countLongWords(['cat', 'apple', 'dog', 'banana']))
console.log(countLongWords(['a', 'to', 'be']))
