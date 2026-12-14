type ReadOnly<T> = {
  readonly [K in keyof T]: T[K]
}

type Endpoint = ReadOnly<{ host: string; port: number }>

const service: Endpoint = { host: 'localhost', port: 8080 }
console.log(`${service.host}:${service.port}`)
