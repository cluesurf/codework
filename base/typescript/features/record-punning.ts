export interface Endpoint {
  host: string
  port: number
}

export function buildEndpoint(): Endpoint {
  const host = 'api.local'
  const port = 443
  return { host, port }
}

const { host, port } = buildEndpoint()
console.log(host, port)
