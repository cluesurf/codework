export function sumAll(...values) {
  return values.reduce((total, current) => total + current, 0)
}

export function SumBadge() {
  return <output>{`${sumAll(1, 2, 3, 4)} / ${sumAll()}`}</output>
}
