// @tsrx/language-server provides hover signature `(name: string) => string`
// and go-to-definition across both TypeScript code and template expressions.
export function greet(name: string): string {
  return `Hello, ${name}!`
}

export function GreetingView({ name }: { name: string }) @{
  const message = greet(name)
  <>
    <p>{message}</p>
  </>
}
