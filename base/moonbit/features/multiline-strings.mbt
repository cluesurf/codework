fn main {
  let address =
    #|Line 1
    #|Line 2
  let lines = address.split("\n").collect()
  println("\{lines.length()} \{address}")
}
