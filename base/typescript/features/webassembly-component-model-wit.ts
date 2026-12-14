// Bound via jco componentize from greeter.wit:
// interface greeter { record person { name: string, age: u32 } greet: func(p: person) -> string }
export interface Person {
  name: string
  age: number
}

export const greeter = {
  greet(person: Person): string {
    return `Hello, ${person.name} (${person.age})`
  },
}

console.log(greeter.greet({ name: 'Ada', age: 36 }))
