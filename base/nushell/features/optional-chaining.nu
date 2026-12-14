def city-of [user: record]: nothing -> string {
  $user.profile?.city? | default "unknown"
}

print (city-of { profile: { city: "Berkeley" } })
print (city-of {})
