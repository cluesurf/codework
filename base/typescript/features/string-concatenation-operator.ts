export function concat(first: string, second: string, third = ''): string {
  return first + second + third
}

const first = 'Ada'
const last = 'Lovelace'
export const fullName = first + ' ' + last

console.log(fullName)
console.log(concat('Ada', ' ', 'Lovelace'))
console.log(concat('v', '2'))
