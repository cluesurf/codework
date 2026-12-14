export function blockScopeDemo() {
  const total = 10
  let innerTotal = 0
  {
    const total = 25
    innerTotal = total
  }
  return [innerTotal, total]
}

export function ScopeOutput() {
  const [innerTotal, outerTotal] = blockScopeDemo()
  return <output>{`${innerTotal}, ${outerTotal}`}</output>
}
