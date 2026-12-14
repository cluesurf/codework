function displayName(nickname: string | null): string {
  if (nickname === null) {
    return 'guest'
  }
  return nickname
}

const nickname: string | null = null
console.log(displayName(nickname))
console.log(displayName('Ada'))
