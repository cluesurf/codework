const colors = [
  'red',
  'green',
  'blue',
]

function joinTwo(
  first: string,
  second: string,
): string {
  return `${first}-${second}`
}

console.log(colors.length)
console.log(joinTwo('red', 'blue',))
