export type Ordered = number | string;

export class Token {
  readonly label: string = "token";
}

export function largest<T extends Ordered>(first: T, second: T): T {
  return first >= second ? first : second;
}

console.log(largest(7, 12));
console.log(largest("apple", "pear"));
// largest(new Token(), new Token()) fails at compile time: Token does not satisfy Ordered.
