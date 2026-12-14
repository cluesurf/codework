interface User {
  id: number
  name: string
  active: boolean
}

function sortedKeys(user: User): string[] {
  return Object.keys(user).sort()
}

console.log(sortedKeys({ id: 7, name: 'Ada', active: true }))
