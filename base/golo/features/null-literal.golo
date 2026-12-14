module demo.NullLiteral

function displayName = |nickname| {
  if nickname == null {
    return "guest"
  }
  return nickname
}

function main = |args| {
  let nickname = null
  println(displayName(nickname))
  println(displayName(""))
}
