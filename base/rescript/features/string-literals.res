let greeting = "Hello, \"world\"\n"

assert(String.length(greeting) == 15)
assert(greeting->String.endsWith("\n"))
assert(greeting->String.includes("\"world\""))
Console.log(String.length(greeting))
