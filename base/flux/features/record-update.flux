import "array"

profile = { name: "Ada", role: "member", active: true }
promoted = { profile with role: "admin" }

array.from(rows: [
    { originalRole: profile.role, promotedRole: promoted.role, active: promoted.active },
]) |> yield(name: "profile_update")
