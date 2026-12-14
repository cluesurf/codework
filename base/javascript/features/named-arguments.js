// JavaScript emulates named arguments by passing a destructured options object.
function connect({ host, port, tls = false }) {
  const scheme = tls ? 'https' : 'http'
  return `${scheme}://${host}:${port}`
}

const endpoint = connect({ tls: true, port: 443, host: 'example.com' })
console.log(endpoint)
