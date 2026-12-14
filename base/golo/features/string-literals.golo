module demo.StringLiterals

function main = |args| {
  let greeting = "Hello, \"world\"\n"
  let endsWithNewline = greeting: endsWith("\n")
  println(greeting: length())
  println(endsWithNewline)
}
