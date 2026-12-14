// TSRX uses TypeScript control flow and @switch as an exhaustive matching workaround.
export function classifyScore(score: number): string {
  switch (true) {
    case score === 100:
      return 'perfect'
    case score >= 80 && score <= 99:
      return 'strong'
    case score >= 60 && score <= 79:
      return 'passing'
    default:
      return 'retry'
  }
}

console.log([100, 88, 65, 42].map(classifyScore))
