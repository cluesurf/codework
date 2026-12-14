proc displayName(nickname: cstring): string =
  if nickname.isNil:
    "guest"
  else:
    $nickname

var nickname: cstring = nil
echo displayName(nickname)
echo displayName(cstring("Ada"))
echo displayName(cstring(""))
