interface User {
  id: number
  name: string
}

type UserName = User['name']

function greetName(name: UserName): string {
  return `Hi ${name}`
}

console.log(greetName('Ada'))
