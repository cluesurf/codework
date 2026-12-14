fun greet(name: String, punctuation: String = "!"): String =
    "Hello, $name$punctuation"

println(greet("Ada"))
println(greet("Ada", "?"))
