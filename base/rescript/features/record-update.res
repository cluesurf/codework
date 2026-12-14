type profile = {
  name: string,
  role: string,
  active: bool,
}

let original = {name: "Ada", role: "member", active: true}
let promoted = {...original, role: "admin"}

assert(promoted == {name: "Ada", role: "admin", active: true})
assert(original.role == "member")
Console.log((promoted.role, original.role))
