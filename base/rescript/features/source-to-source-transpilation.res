// `rescript build` transpiles this typed module into readable JavaScript:
//   function greet(name) { return "Hello, " + name + "!"; }
let greet = (name: string): string => `Hello, ${name}!`

let greeting = greet("Ada")
assert(greeting == "Hello, Ada!")
Console.log(greeting)
