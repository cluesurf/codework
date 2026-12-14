const target: Record<string, string> = { host: 'db' }
const accessedKeys: string[] = []

const proxy = new Proxy(target, {
  get(obj, key: string) {
    accessedKeys.push(key)
    return key in obj ? obj[key] : `missing:${key}`
  },
})

console.log(proxy.host, proxy.port, accessedKeys)
