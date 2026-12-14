function dynamicSequence() {
  let slot = 10
  const numericResult = slot + 5
  slot = 'ten'
  const stringLength = slot.length
  return [numericResult, stringLength]
}

console.log(dynamicSequence())
