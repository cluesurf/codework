// Run `pony-lsp` in a workspace with `corral.json` to inspect hover types
// and jump to definitions for `Greeting.greet`.
primitive Greeting
  fun greet(name: String): String =>
    "Hello, " + name

actor Main
  new create(env: Env) =>
    env.out.print(Greeting.greet("Ada"))
