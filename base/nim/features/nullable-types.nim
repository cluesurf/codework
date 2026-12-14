type
  Nick = ref object
    text: string

proc findNick(id: int): Nick =
  if id == 1: Nick(text: "ada")
  else: nil

proc nickLength(id: int): int =
  let nick = findNick(id)
  if nick.isNil:
    return 0
  nick.text.len

echo nickLength(1)
echo nickLength(9)
