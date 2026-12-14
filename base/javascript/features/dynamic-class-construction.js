function createClass(className, methods) {
  const DynamicClass = class {
    constructor(name) {
      this.name = name
    }
  }
  Object.defineProperty(DynamicClass, 'name', { value: className })
  Object.assign(DynamicClass.prototype, methods)
  return DynamicClass
}

const DynamicGreeter = createClass('DynamicGreeter', {
  greet() {
    return `hi from ${this.name}`
  },
})

const greeter = new DynamicGreeter('Ada')
console.log(DynamicGreeter.name)
console.log(greeter.greet())
