module record_update {
  type Profile = { name: str, role: str, active: bool }

  pure val original: Profile = { name: "Ada", role: "member", active: true }
  pure val promoted: Profile = { ...original, role: "admin" }

  run recordUpdateTest = {
    assert(promoted == { name: "Ada", role: "admin", active: true } and original.role == "member")
  }
}
