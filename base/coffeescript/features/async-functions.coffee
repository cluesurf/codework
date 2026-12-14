fetchGreeting = (name) ->
  resolved = await Promise.resolve name
  "Hello, #{resolved}!"

fetchGreeting("Ada").then (msg) -> console.log msg
