export function dynamicSequence() {
  let slot = 10
  const numericResult = slot + 5
  slot = 'ten'
  const textLength = slot.length
  return [numericResult, textLength]
}

export function DynamicOutput() {
  const [numericResult, textLength] = dynamicSequence()
  return <output>{`${numericResult}, ${textLength}`}</output>
}
