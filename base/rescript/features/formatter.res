// Format deterministically into canonical ReScript style with:
//   rescript format formatter.res
let greet = (name: string): string => {
  let trimmed = String.trim(name)
  `Hello, ${trimmed}!`
}

let message = greet(" Ada ")
assert(message == "Hello, Ada!")
Console.log(message)
