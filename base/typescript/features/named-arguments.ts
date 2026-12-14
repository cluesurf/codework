interface ConnectOptions {
  host: string
  port: number
  tls: boolean
}

function connect({ host, port, tls }: ConnectOptions): string {
  const scheme = tls ? 'https' : 'http'
  return `${scheme}://${host}:${port}`
}

console.log(connect({ tls: true, port: 443, host: 'example.com' }))
