function displayName(nickname) {
  if (nickname === null) {
    return 'guest'
  }
  return nickname
}

const nickname = null
console.log(displayName(nickname))
console.log(displayName('Ada'))
