// Formatted deterministically with Prettier and the TSRX plugin:
// npx prettier --write formatter.tsrx
export function greet(name: string): string {
  return `Hello, ${name}!`
}

export function Greeting({ name }: { name: string }) @{
  <>
    <span>{greet(name)}</span>
  </>
}
