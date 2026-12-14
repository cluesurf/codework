read-city = (user) ->
  user?.profile?.city ? "unknown"

console.log read-city { profile: { city: "London" } }
console.log read-city { profile: null }
console.log read-city null
