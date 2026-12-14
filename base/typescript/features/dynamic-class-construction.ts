export interface Greeter {
  readonly name: string
  greet(): string
}

export type GreeterConstructor = new (name: string) => Greeter

export function createGreeterClass(
  className: string,
  greetMethod: (this: Greeter) => string,
): GreeterConstructor {
  const DynamicClass = class implements Greeter {
    readonly name: string

    constructor(name: string) {
      this.name = name
    }

    greet(): string {
      return greetMethod.call(this)
    }
  }
  Object.defineProperty(DynamicClass, 'name', { value: className })
  return DynamicClass
}

export const DynamicGreeter = createGreeterClass('DynamicGreeter', function () {
  return `hi from ${this.name}`
})

const greeter = new DynamicGreeter('Ada')
console.log(DynamicGreeter.name)
console.log(greeter.greet())
