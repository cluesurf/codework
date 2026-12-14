// Transpile with: tsc --jsx react-jsx source-to-source-transpilation.tsx
// Emits readable JavaScript with type annotations erased and JSX lowered to `jsx(...)` calls.
export function greet(name: string): string {
  return `Hello, ${name}!`;
}

export function Greeting({ name }: { name: string }) {
  return <p>{greet(name)}</p>;
}

console.log(greet("Ada"));
