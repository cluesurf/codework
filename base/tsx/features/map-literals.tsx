export const ports: Record<string, number> = {
  http: 80,
  https: 443,
  ssh: 22,
};

export function lookupPort(protocol: string): number | undefined {
  return ports[protocol];
}

console.log(lookupPort("https"));
console.log(lookupPort("ssh"));
