type Profile {
  name : String,
  role : String,
  active : Bool
}

module Profiles {
  fun promote : Tuple(Profile, Profile) {
    let profile = { name: "Ada", role: "member", active: true }
    let promoted = { profile | role: "admin" }
    {profile, promoted}
  }
}
