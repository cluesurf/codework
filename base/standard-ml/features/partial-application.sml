fun formatTag prefix text = prefix ^ text

val infoLog = formatTag "[info] "
val message = infoLog "ready"

val () =
  print (message ^ "\n")
