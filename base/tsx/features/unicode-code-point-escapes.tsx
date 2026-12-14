export const badge = "\u{03BB} \u{1F680}";

export function scalarValues(text: string): number[] {
  return Array.from(text, (symbol) => symbol.codePointAt(0) ?? 0);
}

export function UnicodeBadge() {
  return <span>{badge}</span>;
}

console.log(badge, scalarValues(badge));
