let greet = (name: string, ~punctuation: string="!"): string =>
  `Hello, ${name}${punctuation}`

let excited = greet("Ada")
let curious = greet("Ada", ~punctuation="?")

assert(excited == "Hello, Ada!")
assert(curious == "Hello, Ada?")
Console.log((excited, curious))
