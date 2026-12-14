export const colors = [
  'red',
  'green',
  'blue',
]

export function joinTwo(
  first,
  second,
) {
  return `${first}-${second}`
}

export function PalettePreview() {
  const pair = joinTwo(
    colors[0],
    colors[2],
  )
  return <span data-count={colors.length}>{pair}</span>
}
