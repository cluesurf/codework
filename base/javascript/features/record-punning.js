function buildEndpoint() {
  const host = 'api.local'
  const port = 443
  return { host, port }
}

const endpoint = buildEndpoint()
const { host, port } = endpoint
console.log(host, port)
