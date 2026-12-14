struct User {
  name : String
} derive(Eq, Show)

fn main {
  let a : User = { name: "Ada" }
  let b : User = { name: "Ada" }
  println("\{a == b} \{a}")
}
