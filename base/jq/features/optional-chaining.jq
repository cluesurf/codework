def userCity:
  .user.profile.city? // "unknown";

[
  { user: { profile: { city: "Berkeley" } } },
  { user: null },
  {}
] | map(userCity)
