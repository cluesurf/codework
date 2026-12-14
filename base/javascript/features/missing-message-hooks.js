class DynamicProxy {
  constructor() {
    return new Proxy(this, {
      get(target, property, receiver) {
        if (typeof property === 'symbol' || property in target) {
          return Reflect.get(target, property, receiver)
        }
        return (...argumentsList) =>
          `called:${String(property)}(${argumentsList.join(', ')})`
      },
    })
  }
}

const proxy = new DynamicProxy()
console.log(proxy.fetchUser(42))
console.log(proxy.ping())
