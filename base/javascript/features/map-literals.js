// JavaScript initializes a Map inline from an array literal of [key, value] pairs.
const ports = new Map([
  ['http', 80],
  ['https', 443],
  ['ssh', 22],
])

function lookupPort(protocol) {
  return ports.get(protocol)
}

console.log(lookupPort('https'))
console.log(lookupPort('ssh'))
