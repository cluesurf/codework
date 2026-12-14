export function greet(name, punctuation = '!') {
  return `Hello, ${name}${punctuation}`
}

export function GreetingPair() {
  return (
    <div>
      <span>{greet('Ada')}</span>
      <span>{greet('Ada', '?')}</span>
    </div>
  )
}
