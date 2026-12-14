struct Profile {
  city: str?;
}

struct User {
  profile: Profile?;
}

let ada = User { profile: Profile { city: "Berkeley" } };
let guest = User { profile: nil };

assert((ada.profile?.city ?? "unknown") == "Berkeley");
assert((guest.profile?.city ?? "unknown") == "unknown");
