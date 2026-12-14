struct Node {
  label : String
  values : Array[Int]
} derive(Eq)

fn main {
  let first : Node = { label: "a", values: [1, 2] }
  let second : Node = { label: "a", values: [1, 2] }
  let third : Node = { label: "a", values: [1, 3] }
  println("\{first == second} \{first == third}")
}
