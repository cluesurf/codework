const target = { host: 'db' }
const accessedKeys = []

const proxy = new Proxy(target, {
  get(obj, key) {
    accessedKeys.push(String(key))
    return key in obj ? obj[key] : `missing:${String(key)}`
  },
})

console.log(proxy.host, proxy.port, accessedKeys)
