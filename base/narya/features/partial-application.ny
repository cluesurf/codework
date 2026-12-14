def formatTag (prefix : String) (text : String) : String :=
  concat prefix text

def infoLog : String -> String := formatTag "[info] "
def message : String := infoLog "ready" -- "[info] ready"
