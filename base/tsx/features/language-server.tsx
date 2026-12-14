// TypeScript's `tsserver` provides hover types and go-to-definition for both functions and JSX props.
export function greet(name: string): string {
  return `Hello, ${name}!`;
}

export function Greeting({ name }: { name: string }) {
  return <p>{greet(name)}</p>;
}

export const greetingView = <Greeting name="Ada" />;
console.log(greet("Ada"));
