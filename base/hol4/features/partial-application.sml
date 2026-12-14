fun formatTag (prefix : string) (text : string) : string =
  prefix ^ text

val infoLog : string -> string = formatTag "[info] "
val message : string = infoLog "ready"

val checked = (message = "[info] ready")
