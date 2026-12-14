export const nickname: string | null = null

export function display_name(name: string | null): string {
  if (name === null) {
    return 'guest'
  }
  return name
}

console.log(display_name(nickname))
console.log(display_name('Ada'))
console.log(display_name(''))
