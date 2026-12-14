def formatTag (prefix : String) (text : String) : String :=
  prefix ++ text

def infoLog : String -> String := formatTag "[info] "

#eval infoLog "ready"
