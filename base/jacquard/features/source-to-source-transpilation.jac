-- Transpile to readable C source: jac compile --emit-c greet.jac
greet : (Text) ->{} Text
greet(name) = "Hello, " ++ name ++ "!"

main : () ->{Console} Unit
main() = console.println(greet("Ada"))
