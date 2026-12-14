export type Ordered = number | string;

export function largest<T extends Ordered>(first: T, second: T): T {
  return first >= second ? first : second;
}

export class Token {
  readonly id = 1;
}

// largest(new Token(), new Token()) -> compile error: Token does not satisfy Ordered.
console.log(largest(7, 12));
console.log(largest("apple", "pear"));
