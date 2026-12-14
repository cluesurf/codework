export function greet(name: string, punctuation = "!"): string {
  return `Hello, ${name}${punctuation}`;
}

export function Greeting({ name, punctuation = "!" }: { name: string; punctuation?: string }) {
  return <p>{greet(name, punctuation)}</p>;
}

console.log(greet("Ada"));
console.log(greet("Ada", "?"));
