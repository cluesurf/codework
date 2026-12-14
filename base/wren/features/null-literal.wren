var displayName = Fn.new { |nickname|
  if (nickname == null) return "guest"
  return nickname
}

var nickname = null
System.print(displayName.call(nickname))
System.print(displayName.call(""))
System.print(displayName.call("Ada"))
