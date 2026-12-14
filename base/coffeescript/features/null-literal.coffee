nickname = null

displayName = (name) ->
  if name? then name else "guest"

console.log displayName(nickname), displayName("")
