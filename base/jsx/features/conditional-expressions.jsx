export function classify(temp) {
  const tier = temp >= 30 ? 'hot' : temp >= 15 ? 'mild' : 'cold'
  return tier
}

export function WeatherTag({ temp }) {
  return <span data-tier={classify(temp)}>{classify(temp)}</span>
}
