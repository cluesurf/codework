getCity = (user) ->
  user?.profile?.city ? "unknown"

console.log getCity({profile: {city: "Oakland"}}), getCity({})
