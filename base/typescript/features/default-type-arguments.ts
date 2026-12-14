class Container<T = string> {
  constructor(public value: T) {}
}

const defaultBox = new Container('ready')
const numberBox = new Container<number>(42)

console.log(defaultBox.value, numberBox.value)
