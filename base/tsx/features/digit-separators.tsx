export const oneMillion = 1_000_000;
export const matchesPlainLiteral = oneMillion === 1000000;

export function MillionBadge() {
  return <output>{oneMillion.toLocaleString("en-US")}</output>;
}

console.log(oneMillion, matchesPlainLiteral);
