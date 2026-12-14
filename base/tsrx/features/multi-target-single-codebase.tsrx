// One shared TSRX file compiles via @tsrx/react, @tsrx/vue, @tsrx/solid, or @tsrx/hono.
export function greet(name: string): string {
  return 'Hello, ' + name + '!'
}

export function GreetingCard({ name }: { name: string }) @{
  const text = greet(name)
  <>
    <section class="greeting">
      <p>{text}</p>
    </section>
  </>
}

console.log(greet('Ada'))
