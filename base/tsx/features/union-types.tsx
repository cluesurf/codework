export function formatId(id: number | string): string {
  return typeof id === "number" ? `#${id}` : `@${id}`;
}

export function IdentityTag({ id }: { id: number | string }) {
  return <code>{formatId(id)}</code>;
}

console.log(formatId(42));
console.log(formatId("ada"));
