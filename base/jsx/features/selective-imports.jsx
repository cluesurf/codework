import { min, max } from './stats.jsx'

export function BoundsSummary({ left, right }) {
  // Referencing abs(-3) here fails because only min and max were imported.
  return (
    <output>
      {`${min(left, right)}..${max(left, right)}`}
    </output>
  )
}
