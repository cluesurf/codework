// JSX compilers (esbuild, Babel, SWC) transpile JSX syntax into standard JS calls:
// jsx('p', { children: `Hello, ${name}!` })
export function greet(name) {
  return `Hello, ${name}!`
}

export function GreetingView({ name = 'Ada' }) {
  return <p>{greet(name)}</p>
}
