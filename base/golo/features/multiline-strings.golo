module demo.MultilineStrings

function main = |args| {
  let address = """Line 1
Line 2"""
  let lines = address: split("\n")
  println(lines: length())
  println(address)
}
