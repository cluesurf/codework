export interface Greeter {
  greet(name: string): string;
}

export class FriendlyGreeter implements Greeter {
  greet(name: string): string {
    return `Hello, ${name}!`;
  }
}

export function greetViaContract(greeter: Greeter, name: string): string {
  return greeter.greet(name);
}

const greeter: Greeter = new FriendlyGreeter();
assert(greetViaContract(greeter, "Ada") == "Hello, Ada!");
