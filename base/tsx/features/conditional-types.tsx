export type Unwrap<T> = T extends readonly (infer Element)[] ? Element : T;

const item: Unwrap<string[]> = "Ada";
const count: Unwrap<number> = 42;

export function Summary() {
  return (
    <p>
      {item}: {count}
    </p>
  );
}

console.log(item, count);
