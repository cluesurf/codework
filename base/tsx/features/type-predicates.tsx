export interface User {
  readonly name: string;
}

export function isUser(value: unknown): value is User {
  return (
    typeof value === "object" &&
    value !== null &&
    "name" in value &&
    typeof (value as { name: unknown }).name === "string"
  );
}

export function greetMaybe(value: unknown): string {
  return isUser(value) ? `Hello ${value.name}` : "guest";
}

console.log(greetMaybe({ name: "Ada" }));
console.log(greetMaybe(42));
