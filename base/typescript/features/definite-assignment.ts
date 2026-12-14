export function classifyScore(score: number): string {
  let status: string
  if (score >= 50) {
    status = 'high'
  } else {
    status = 'low'
  }
  // Omitting the else branch causes TS2454: Variable 'status' is used before being assigned.
  return status
}

console.log(classifyScore(72))
console.log(classifyScore(30))
