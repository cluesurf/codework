const base = 10

export function addBase(x) {
  return x + base
}

export function caller() {
  const base = 100
  void base
  return addBase(5)
}

export function LexicalOutput() {
  return <output>{caller()}</output>
}
