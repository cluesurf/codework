export const badge = '\u{03BB} \u{1F680}'

export function scalarValues(text) {
  return [...text].map((character) => character.codePointAt(0))
}

export function RocketBadge() {
  return <span data-scalars={scalarValues(badge).join(',')}>{badge}</span>
}
