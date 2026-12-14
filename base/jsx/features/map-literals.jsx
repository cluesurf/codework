export function lookupPort(service) {
  const ports = {
    http: 80,
    https: 443,
    ssh: 22,
  }
  return ports[service]
}

export function PortPair() {
  return <output>{`${lookupPort('https')}, ${lookupPort('ssh')}`}</output>
}
