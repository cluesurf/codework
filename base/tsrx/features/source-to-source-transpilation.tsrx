// Transpiled by @tsrx/compiler into readable JavaScript/JSX for the target framework.
export function greet(name: string): string {
  return `Hello, ${name}!`
}

export function GreetingBanner({ name }: { name: string }) @{
  <>
    <p>{greet(name)}</p>
  </>
}

console.log(greet('Ada'))
