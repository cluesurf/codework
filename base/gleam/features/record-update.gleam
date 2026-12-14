pub type Profile {
  Profile(name: String, role: String, active: Bool)
}

pub fn promote() -> #(Profile, String) {
  let original = Profile(name: "Ada", role: "member", active: True)
  let promoted = Profile(..original, role: "admin")
  #(promoted, original.role)
}
