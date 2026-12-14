// Facade module prelude.jsx reexports clamp from ./math-internal.jsx.
export { clamp } from './math-internal.jsx'

export function ClampedMetric({ value, clampFn }) {
  return <output>{clampFn(value, 0, 10)}</output>
}
