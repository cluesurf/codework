// Run `rescript-language-server` in any LSP editor:
// hovering on `greet` reports `string => string` and jumps directly to its binding.
let greet = (name: string): string => `Hello, ${name}!`

let message = greet("Ada")
assert(message == "Hello, Ada!")
Console.log(message)
