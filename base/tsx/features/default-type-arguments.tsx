export class Container<T = string> {
  constructor(public readonly value: T) {}
}

export const defaultContainer: Container = new Container("ready");
export const numberContainer = new Container<number>(42);

console.log(defaultContainer.value);
console.log(numberContainer.value);
