export function makeAdder(step) {
  return (value) => value + step
}

export const addFive = makeAdder(5)

export function AdderPreview() {
  return <output>{`${addFive(7)} / ${makeAdder(10)(3)}`}</output>
}
