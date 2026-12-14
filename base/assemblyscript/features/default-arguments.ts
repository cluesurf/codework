export function greet(name: string, punctuation: string = "!"): string {
  return `Hello, ${name}${punctuation}`;
}

assert(greet("Ada") == "Hello, Ada!");
assert(greet("Ada", "?") == "Hello, Ada?");
