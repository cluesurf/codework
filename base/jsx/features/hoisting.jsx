export function hoistingDemo() {
  const doubled = doubleValue(6)
  const initialBanner = banner
  var banner = 'active'
  return { doubled, initialBanner, banner }
}

function doubleValue(n) {
  return n * 2
}

export function HoistSummary() {
  const result = hoistingDemo()
  return <output>{`${result.doubled} / ${String(result.initialBanner)}`}</output>
}
