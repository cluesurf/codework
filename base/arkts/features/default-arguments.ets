export function greet(name: string, punctuation: string = "!"): string {
  return `Hello, ${name}${punctuation}`;
}

console.log(greet("Ada"));
console.log(greet("Ada", "?"));
