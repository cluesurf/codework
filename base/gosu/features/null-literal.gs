function displayName(nickname : String) : String {
  if (nickname == null) {
    return "guest"
  }
  return nickname
}

var nickname : String = null
print(displayName(nickname))
print(displayName("Ada"))
