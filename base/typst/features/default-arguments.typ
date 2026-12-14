#let greet(name, punctuation: "!") = {
  "Hello, " + name + punctuation
}

#assert.eq(greet("Ada"), "Hello, Ada!")
#assert.eq(greet("Ada", punctuation: "?"), "Hello, Ada?")
