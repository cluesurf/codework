module demo.ImmutableBindings

function main = |args| {
  let port = 8080
  let nextPort = port + 1
  # Reassigning `port = 9090` is rejected by the Golo compiler because `let` is final
  println([port, nextPort])
}
