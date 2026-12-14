// Formatted deterministically with ecosystem formatters: `prettier --write` or `biome format`.
export function greet(name: string): string {
  return `Hello, ${name}!`;
}

export function Greeting({ name }: { name: string }) {
  return <p>{greet(name)}</p>;
}

console.log(greet("Ada"));
