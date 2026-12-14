struct Profile {
  name : String
  role : String
  active : Bool
} derive(Show)

fn main {
  let original : Profile = { name: "Ada", role: "member", active: true }
  let promoted = { ..original, role: "admin" }
  println("promoted=\{promoted}")
  println("original_role=\{original.role}")
}
