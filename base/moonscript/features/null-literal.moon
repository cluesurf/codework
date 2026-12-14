display_name = (nickname) ->
  if nickname == nil
    "guest"
  else
    nickname

nickname = nil
print display_name nickname
print display_name ""
