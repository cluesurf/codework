type Getters<T> = {
  [K in keyof T as `get${Capitalize<string & K>}`]: () => T[K]
}

interface Person {
  name: string
  age: number
}

const getters: Getters<Person> = {
  getName: () => 'Ada',
  getAge: () => 36,
}

console.log(getters.getName(), getters.getAge())
