export const ports: Record<string, number> = {
  http: 80,
  https: 443,
  ssh: 22,
}

export function lookupPort(scheme: string): number | undefined {
  return ports[scheme]
}

console.log(lookupPort('https'))
console.log(lookupPort('ssh'))
