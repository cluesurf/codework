type Named = { name: string }
type Aged = { age: number }

function badge(person: Named & Aged): string {
  return `${person.name} (${person.age})`
}

console.log(badge({ name: 'Ada', age: 36 }))
