export const greeting = 'Hello, "world"\n'
export const greetingLength = greeting.length

export function GreetingLine() {
  return <pre data-length={greetingLength}>{greeting}</pre>
}
