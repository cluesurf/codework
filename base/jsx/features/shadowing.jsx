export function shadowDemo() {
  const value = '42'
  return ((parsed) => {
    const value = parsed
    return ((doubled) => {
      const value = doubled
      return value
    })(value * 2)
  })(Number.parseInt(value, 10))
}

export function ShadowResult() {
  return <output>{shadowDemo()}</output>
}
