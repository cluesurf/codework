export class Container<T = string> {
  value: T;

  constructor(value: T) {
    this.value = value;
  }
}

const defaultBox = new Container("ready");
const integerBox = new Container<i32>(42);
assert(defaultBox.value == "ready");
assert(integerBox.value == 42);
