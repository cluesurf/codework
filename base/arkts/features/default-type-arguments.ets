export class Container<T = string> {
  value: T;

  constructor(value: T) {
    this.value = value;
  }
}

const defaultBox: Container = new Container("ready");
const intBox: Container<number> = new Container<number>(42);

console.log(defaultBox.value);
console.log(intBox.value);
