// Compile the exact same module to native C or JavaScript:
//   koka --target=c -o greet multi-target-single-codebase.kk
//   koka --target=js multi-target-single-codebase.kk
pub fun greet(name : string) : string
  "Hello, " ++ name ++ "!"

pub fun main()
  println(greet("Ada"))
