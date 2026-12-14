export function makeAdder(offset) {
  return (value) => value + offset
}

export const addSeven = makeAdder(7)
export const addTen = makeAdder(10)

export function OffsetPanel({ value }) {
  return <span>{`${addSeven(value)} / ${addTen(value)}`}</span>
}
