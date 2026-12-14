// Componentized via jco from greeter.wit:
// interface greeter { record person { name: string, age: u32 } greet: func(p: person) -> string }
export const greeter = {
  greet({ name, age }) {
    return `Hello, ${name} (${age})`
  },
}

console.log(greeter.greet({ name: 'Ada', age: 36 }))
