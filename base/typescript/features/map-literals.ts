// TypeScript has no dedicated Map literal syntax, so initialize Map from an inline entry list.
export const ports = new Map<string, number>([
  ['http', 80],
  ['https', 443],
  ['ssh', 22],
])

export function lookupPort(protocol: string): number | undefined {
  return ports.get(protocol)
}

console.log(lookupPort('https'))
console.log(lookupPort('ssh'))
