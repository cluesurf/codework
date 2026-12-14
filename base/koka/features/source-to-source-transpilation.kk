// Transpile typed Koka directly into readable JavaScript or C source:
//   koka --target=js --compile source-to-source-transpilation.kk
//   koka --target=c --compile source-to-source-transpilation.kk
pub fun greet(name : string) : string
  "Hello, " ++ name ++ "!"

pub fun main()
  println(greet("Ada"))
