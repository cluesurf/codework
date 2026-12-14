type DynamicMethod = (...parameters: unknown[]) => string

export class DynamicProxy {
  [method: string]: DynamicMethod

  constructor() {
    return new Proxy(this, {
      get(target, property, receiver) {
        if (Reflect.has(target, property)) {
          return Reflect.get(target, property, receiver)
        }
        const methodName = String(property)
        return (...parameters: unknown[]) =>
          `called:${methodName}(${parameters.join(', ')})`
      },
    })
  }
}

const proxy = new DynamicProxy()
console.log(proxy.fetchUser(42))
console.log(proxy.ping())
