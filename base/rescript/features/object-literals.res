let user = {
  "name": "Ada",
  "role": "admin",
  "greet": () => "Hello, Ada",
}

let greeting = user["greet"]()
let role = user["role"]

assert(greeting == "Hello, Ada")
assert(role == "admin")
Console.log((greeting, role))
