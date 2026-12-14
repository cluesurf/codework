export interface User {
  readonly id: number;
  readonly name: string;
}

export type UserName = User["name"];

export function greetName(name: UserName): string {
  return `Hi ${name}`;
}

// greetName(42) -> compile-time type error: number is not assignable to string.
console.log(greetName("Ada"));
