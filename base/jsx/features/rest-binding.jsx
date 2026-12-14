export function split(values) {
  const [head, ...tail] = values
  return { head, tail }
}

export function SequencePreview({ values }) {
  const { head, tail } = split(values)
  return <span data-tail={tail.join(',')}>{head}</span>
}
