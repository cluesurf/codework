export const oneMillion = 1_000_000
export const matchesPlain = oneMillion === 1000000

export function MillionCounter() {
  return <output data-equal={matchesPlain}>{oneMillion}</output>
}
