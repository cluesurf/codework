function sortedKeys(user) {
  return Object.keys(user).sort()
}

console.log(sortedKeys({ id: 7, name: 'Ada', active: true }))
